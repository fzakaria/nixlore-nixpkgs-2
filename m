From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.system_cmds: fix build with clang 16
Date: Sun, 11 Jun 2023 15:06:03 +0000
Message-ID: <235487.r1473729524@nixpkgs.nixlore.dev>
In-Reply-To: <235487@nixpkgs.nixlore.dev>
References: <235487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235487#pullrequestreview-1473729524
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, testing this by passing `-Werror=strict-prototypes` I get a ton more locations that need to be patched. This wasn't the case with Clang 16? I wonder why.

[0001-Fix-implicit-declarations.patch.txt](https://github.com/NixOS/nixpkgs/files/11714949/0001-Fix-implicit-declarations.patch.txt)

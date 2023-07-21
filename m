From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.bluefield2: remove cpu profile
Date: Fri, 21 Jul 2023 14:24:24 +0000
Message-ID: <244330.c1645676251@nixpkgs.nixlore.dev>
In-Reply-To: <244330@nixpkgs.nixlore.dev>
References: <244330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244330#issuecomment-1645676251
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems, that clang cannot compile the BPF code for systemd because of the CPU flag.

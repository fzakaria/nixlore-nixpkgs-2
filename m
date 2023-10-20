From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smile: init at 2.8.1
Date: Fri, 20 Oct 2023 21:15:05 +0000
Message-ID: <235355.r1690906571@nixpkgs.nixlore.dev>
In-Reply-To: <235355@nixpkgs.nixlore.dev>
References: <235355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235355#pullrequestreview-1690906571
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Runs fine

Result of `nixpkgs-review pr 235355` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- smile

The file `/share/smile/smile/smile.in` is executable and has the shebang `#!@PYTHON@`. One of those is likely not intentional.

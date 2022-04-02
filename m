From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Sat, 02 Apr 2022 09:41:31 +0000
Message-ID: <166537.c1086602752@nixpkgs.nixlore.dev>
In-Reply-To: <166537@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#issuecomment-1086602752
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada at some point, we should also check that this builds on `aarch64-linux` because if I run it through my remote docker builder it fails during the jshell test. However, it passes the native image tests so maybe we can fix the following todo:
https://github.com/NixOS/nixpkgs/blob/2d7d3692c125cc07954b342f84c797019c37633c/pkgs/development/compilers/graalvm/community-edition/default.nix#L60-L64

Can you test this on `aarch64-linux`?

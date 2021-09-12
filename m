From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeglut: pull upstream fix for -fno-common compiler
Date: Sun, 12 Sep 2021 09:46:42 +0000
Message-ID: <137506.c917602069@nixpkgs.nixlore.dev>
In-Reply-To: <137506@nixpkgs.nixlore.dev>
References: <137506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137506#issuecomment-917602069
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we need this?

So we can drop this once all packages have been fixed: https://github.com/NixOS/nixpkgs/blob/fe5b774b628837c59299c490dc731f441827410d/pkgs/development/compilers/gcc/common/configure-flags.nix#L224-L226

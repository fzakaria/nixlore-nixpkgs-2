From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: add mips64el bootstrap-files
Date: Fri, 08 Jul 2022 10:17:28 +0000
Message-ID: <180223.c1178815688@nixpkgs.nixlore.dev>
In-Reply-To: <180223@nixpkgs.nixlore.dev>
References: <180223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180223#issuecomment-1178815688
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have verified that, on mips64el-linux-gnuabi64, ef3fe254f3c59455386bc92fe84164f9679b92b1 plus this PR will successfully bootstrap stdenv and build `hello`.

I'm currently doing `nix build -f. -L nix` under the same conditions to make sure nix can be built out of nixpkgs.  As soon as that build completes I will undraftify this and declare victory.

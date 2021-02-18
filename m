From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gambit: refactor
Date: Thu, 18 Feb 2021 14:38:30 +0000
Message-ID: <113405.rc578469613@nixpkgs.nixlore.dev>
In-Reply-To: <113405.rc577888419@nixpkgs.nixlore.dev>
References: <113405@nixpkgs.nixlore.dev> <113405.rc577888419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113405#discussion_r578469613
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/build.nix b/pkgs/development/compilers/gambit/build.nix
> @@ -25,10 +25,11 @@ gccStdenv.mkDerivation rec {
>    inherit src version git-version;

It is necessary to inherit src.

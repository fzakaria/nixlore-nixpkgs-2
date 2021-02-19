From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gambit: refactor
Date: Fri, 19 Feb 2021 09:52:35 +0000
Message-ID: <113405.rc579060325@nixpkgs.nixlore.dev>
In-Reply-To: <113405.rc577888419@nixpkgs.nixlore.dev>
References: <113405@nixpkgs.nixlore.dev> <113405.rc577888419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113405#discussion_r579060325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/build.nix b/pkgs/development/compilers/gambit/build.nix
> @@ -25,10 +25,11 @@ gccStdenv.mkDerivation rec {
>    inherit src version git-version;

~~Then this is a bug in hammering.~~ Or I should read the warning. I am creating an upstream issue with that.

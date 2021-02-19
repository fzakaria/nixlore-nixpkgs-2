From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gambit: refactor
Date: Fri, 19 Feb 2021 10:01:50 +0000
Message-ID: <113405.rc579066309@nixpkgs.nixlore.dev>
In-Reply-To: <113405.rc577888727@nixpkgs.nixlore.dev>
References: <113405@nixpkgs.nixlore.dev> <113405.rc577888727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113405#discussion_r579066309
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/build.nix b/pkgs/development/compilers/gambit/build.nix
> @@ -83,15 +84,15 @@ gccStdenv.mkDerivation rec {

Ok the second substitution doesn't match anything but the first one does.

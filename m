From: "equill" <equill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbcl 2.1.1: Remove debug output
Date: Mon, 15 Feb 2021 05:58:37 +0000
Message-ID: <113132.rc575957783@nixpkgs.nixlore.dev>
In-Reply-To: <113132.rc575857717@nixpkgs.nixlore.dev>
References: <113132@nixpkgs.nixlore.dev> <113132.rc575857717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113132#discussion_r575957783
X-GitHub-Login: equill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/2.1.1.nix b/pkgs/development/compilers/sbcl/2.1.1.nix
> @@ -21,10 +21,6 @@ stdenv.mkDerivation rec {
>    buildInputs = [texinfo];
>  
>    patchPhase = ''

Thanks for the suggestion. I've implemented that, and added the missing hooks - the effort's trivial, it reduces complaints from the bot, and the reasoning looks sound.
It still compiles and runs, and the resulting compiler cleanly builds a non-trivial project, so it certainly doesn't seem to have hurt anything.

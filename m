From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.furo: fix build
Date: Fri, 11 Feb 2022 17:19:12 +0000
Message-ID: <159255.rc804855607@nixpkgs.nixlore.dev>
In-Reply-To: <159255.rc804849958@nixpkgs.nixlore.dev>
References: <159255@nixpkgs.nixlore.dev> <159255.rc804849958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159255#discussion_r804855607
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/furo/default.nix b/pkgs/development/python-modules/furo/default.nix
> @@ -9,19 +9,33 @@
>  buildPythonPackage rec {
>    pname = "furo";
>    version = "2022.1.2";
> -  format = "flit";
> +  format = "wheel";

Yeah, I don't know what else to do.

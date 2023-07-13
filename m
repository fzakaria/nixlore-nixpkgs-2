From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Thu, 13 Jul 2023 12:18:54 +0000
Message-ID: <241558.rc1262477158@nixpkgs.nixlore.dev>
In-Reply-To: <241558.patch.cc2a41ee7517@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev> <241558.patch.cc2a41ee7517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1262477158
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
> @@ -25,7 +24,7 @@
>  buildPythonPackage rec {
>    pname = "markdown-it-py";
>    version = "2.2.0";
> -  format = "pyproject";
> +  format = "flit";

The flit format is going to be deprecrated, please revert this change to format and nativeBuildInputs.

From: "tuxinaut" <tuxinaut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.2.40 -> 2.3.4
Date: Thu, 04 Nov 2021 08:23:48 +0000
Message-ID: <143689.rc742619068@nixpkgs.nixlore.dev>
In-Reply-To: <143689.rc741770236@nixpkgs.nixlore.dev>
References: <143689@nixpkgs.nixlore.dev> <143689.rc741770236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143689#discussion_r742619068
X-GitHub-Login: tuxinaut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -67,7 +52,7 @@ with py.pkgs; buildPythonApplication rec {
>        --replace "distro>=1.5.0,<1.6.0" "distro"
>    '';
> 
> -  checkInputs = [ jsonschema mock nose ];
> +  checkInputs = [ jsonschema mock pytest pytest-xdist];

:heavy_check_mark:

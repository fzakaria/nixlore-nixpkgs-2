From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Updates 2022-03-30
Date: Thu, 31 Mar 2022 08:28:28 +0000
Message-ID: <166489.rc839322508@nixpkgs.nixlore.dev>
In-Reply-To: <166489.patch.79c72c6b7c98@nixpkgs.nixlore.dev>
References: <166489@nixpkgs.nixlore.dev> <166489.patch.79c72c6b7c98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166489#discussion_r839322508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sagemaker/default.nix b/pkgs/development/python-modules/sagemaker/default.nix
> @@ -17,14 +17,14 @@
>  
>  buildPythonPackage rec {
>    pname = "sagemaker";
> -  version = "2.77.1";
> +  version = "2.82.0";

I think this is sage related and we should skip updating it.

Edit: maybe not, I think only the name is similar.

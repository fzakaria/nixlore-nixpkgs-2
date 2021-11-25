From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python unstable 2021-11-25
Date: Thu, 25 Nov 2021 23:16:42 +0000
Message-ID: <147426.rc757154888@nixpkgs.nixlore.dev>
In-Reply-To: <147426.r816327928@nixpkgs.nixlore.dev>
References: <147426@nixpkgs.nixlore.dev> <147426.r816327928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147426#discussion_r757154888
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
> @@ -13,11 +13,11 @@
>  
>  buildPythonPackage rec {
>    pname = "boto3";
> -  version = "1.18.54"; # N.B: if you change this, change botocore and awscli to a matching version
> +  version = "1.20.13"; # N.B: if you change this, change botocore and awscli to a matching version

Should we also update awscli :thinking: ?

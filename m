From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python unstable 2021-11-25
Date: Fri, 26 Nov 2021 00:19:26 +0000
Message-ID: <147426.rc757165994@nixpkgs.nixlore.dev>
In-Reply-To: <147426.rc757154888@nixpkgs.nixlore.dev>
References: <147426@nixpkgs.nixlore.dev> <147426.rc757154888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147426#discussion_r757165994
X-GitHub-Login: jonringer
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

probably, I'll test that next

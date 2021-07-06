From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.apache-airflow: 1.10.5 -> 2.1.1
Date: Tue, 06 Jul 2021 15:21:26 +0000
Message-ID: <128632.rc664654962@nixpkgs.nixlore.dev>
In-Reply-To: <128632.patch.a3510b8eb61e@nixpkgs.nixlore.dev>
References: <128632@nixpkgs.nixlore.dev> <128632.patch.a3510b8eb61e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128632#discussion_r664654962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-appbuilder/default.nix b/pkgs/development/python-modules/flask-appbuilder/default.nix
> @@ -26,23 +26,18 @@
> [...]
>      inherit version;
> -    sha256 = "00dsfv1apl6483wy20aj91f9h5ak2casbx5vcajv2nd3i7c7v8gx";
> +    sha256 = "13rlpdf3ipm39zpc62sywn8qjn6gwfbgr43x7lqpxr28br2jcg3j";
>    };
>  
> -  patches = [
> -    # https://github.com/dpgaspar/Flask-AppBuilder/pull/1610
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.

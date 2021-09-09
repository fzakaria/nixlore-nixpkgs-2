From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Thu, 09 Sep 2021 21:07:08 +0000
Message-ID: <137069.rc705699007@nixpkgs.nixlore.dev>
In-Reply-To: <137069.rc705178003@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev> <137069.rc705178003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#discussion_r705699007
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-estimator/default.nix b/pkgs/development/python-modules/tensorflow-estimator/default.nix
> @@ -6,13 +6,13 @@
> [...]
> +  version = "2.6.0";
>    format = "wheel";
>  
>    src = fetchPypi {
>      pname = "tensorflow_estimator";
>      inherit version format;
> -    sha256 = "1w0pkcslm6934qqd6m5gxyjdlnb4pbl47k6s99wsh6dyvvr7nysv";
> +    sha256 = "sha256:1zasrzznw9nr42p29ss4fmv95wcvj9f55bxbq1x67nzgk24m4y6g";

Done in https://github.com/NixOS/nixpkgs/pull/137069/commits/fbb90e026bd0b7d05bdc5d02ff96ec1795bba297.

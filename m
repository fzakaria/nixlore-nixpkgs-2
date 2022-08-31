From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.apache-airflow: bump to 2.3.4 and fix
Date: Wed, 31 Aug 2022 14:04:38 +0000
Message-ID: <188306.rc959630011@nixpkgs.nixlore.dev>
In-Reply-To: <188306.rc956572394@nixpkgs.nixlore.dev>
References: <188306@nixpkgs.nixlore.dev> <188306.rc956572394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188306#discussion_r959630011
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
> @@ -58,24 +65,32 @@
> [...]
> +  version = "2.3.4";
>  
>    airflow-src = fetchFromGitHub rec {
>      owner = "apache";
>      repo = "airflow";
>      rev = "refs/tags/${version}";
> -    sha256 = "sha256-N+6ljfSo6+UvSAnvDav6G0S49JZ1VJwxmaiKPV3/DjA=";
> +    # Required because the GitHub archive tarballs don't appear to include tests

Thanks for confirming, thought I was going mad!

From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] staging-next: assorted Python fixes and updates
Date: Mon, 16 May 2022 10:27:25 +0000
Message-ID: <173251.rc873567562@nixpkgs.nixlore.dev>
In-Reply-To: <173251.rc873565438@nixpkgs.nixlore.dev>
References: <173251@nixpkgs.nixlore.dev> <173251.rc873565438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173251#discussion_r873567562
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
> @@ -243,5 +243,6 @@ buildPythonPackage rec {
>      homepage = "https://airflow.apache.org/";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ bhipple costrouc ingenieroariel ];
> +    broken = true;

Done.

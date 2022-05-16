From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] staging-next: assorted Python fixes and updates
Date: Mon, 16 May 2022 10:24:56 +0000
Message-ID: <173251.rc873565438@nixpkgs.nixlore.dev>
In-Reply-To: <173251.patch.681f4c49e9ca@nixpkgs.nixlore.dev>
References: <173251@nixpkgs.nixlore.dev> <173251.patch.681f4c49e9ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173251#discussion_r873565438
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
> @@ -243,5 +243,6 @@ buildPythonPackage rec {
>      homepage = "https://airflow.apache.org/";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ bhipple costrouc ingenieroariel ];
> +    broken = true;

Add a comment why it is broken.

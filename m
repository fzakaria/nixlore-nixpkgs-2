From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.apache-airflow: bump to 2.3.4 and fix
Date: Fri, 09 Sep 2022 23:04:44 +0000
Message-ID: <188306.rc967531717@nixpkgs.nixlore.dev>
In-Reply-To: <188306.patch.2fcdcc75bf22@nixpkgs.nixlore.dev>
References: <188306@nixpkgs.nixlore.dev> <188306.patch.2fcdcc75bf22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188306#discussion_r967531717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
> @@ -238,12 +263,32 @@ buildPythonPackage rec {
> [...]
>    meta = with lib; {
>      description = "Programmatically author, schedule and monitor data pipelines";
>      homepage = "https://airflow.apache.org/";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ bhipple costrouc ingenieroariel ];
> -    # requires extremely outdated versions of multiple dependencies
> -    broken = true;
> +    maintainers = with maintainers; [ bhipple costrouc gbpdt ingenieroariel ];

```suggestion
    maintainers = with maintainers; [ bhipple gbpdt ingenieroariel ];
```

costrouc is inactive, we can remove him

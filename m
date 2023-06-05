From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apache-airflow: 2.5.1 -> 2.6.0, remove from python3Packages
Date: Mon, 05 Jun 2023 07:45:38 +0000
Message-ID: <235081.rc1217661932@nixpkgs.nixlore.dev>
In-Reply-To: <235081.patch.08126bf31403@nixpkgs.nixlore.dev>
References: <235081@nixpkgs.nixlore.dev> <235081.patch.08126bf31403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235081#discussion_r1217661932
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-airflow/python-package.nix b/pkgs/servers/apache-airflow/python-package.nix
> @@ -293,7 +300,7 @@ buildPythonPackage rec {
>    # Note on testing the web UI:
>    # You can (manually) test the web UI as follows:
>    #
> -  #   nix shell .#python3Packages.apache-airflow
> +  #   nix shell .#apache-airflow
>    #   airflow db reset  # WARNING: this will wipe any existing db state you might have!
>    #   airflow db init
>    #   airflow standalone

Verified this still works

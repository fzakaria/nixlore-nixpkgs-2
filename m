From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBCDrivers.redshift: init at 1.4.49.1000
Date: Sun, 27 Mar 2022 12:24:02 +0000
Message-ID: <156831.rc835899546@nixpkgs.nixlore.dev>
In-Reply-To: <156831.patch.6bfb28f90db9@nixpkgs.nixlore.dev>
References: <156831@nixpkgs.nixlore.dev> <156831.patch.6bfb28f90db9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156831#discussion_r835899546
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
> @@ -174,4 +174,45 @@
> [...]
> +        driver = "lib/libamazonredshiftodbc64.so";
> +      };
> +
> +    meta = with lib; {
> +      description = "Amazon Redshift ODBC driver";
> +      homepage = "https://docs.aws.amazon.com/redshift/latest/mgmt/configure-odbc-connection.html";
> +      license = licenses.unfree;
> +      platforms = platforms.linux;

Missing maintainer

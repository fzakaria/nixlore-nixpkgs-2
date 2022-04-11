From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBCDrivers.redshift: init at 1.4.49.1000
Date: Mon, 11 Apr 2022 05:59:15 +0000
Message-ID: <156831.rc846969461@nixpkgs.nixlore.dev>
In-Reply-To: <156831.rc846072205@nixpkgs.nixlore.dev>
References: <156831@nixpkgs.nixlore.dev> <156831.rc846072205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156831#discussion_r846969461
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unixODBCDrivers/default.nix b/pkgs/development/libraries/unixODBCDrivers/default.nix
> @@ -174,4 +174,47 @@
> [...]
> +    version = "1.4.49.1000";
> +
> +    src = fetchurl {
> +      url = "https://s3.amazonaws.com/redshift-downloads/drivers/odbc/${version}/AmazonRedshiftODBC-64-bit-${version}-1.x86_64.deb";
> +      sha256 = "sha256-r5HvsZjB7+x+ClxtWoONkE1/NAbz90NbHfzxC6tf7jA=";
> +    };
> +
> +    nativeBuildInputs = [ dpkg patchelf ];

Done in the latest version

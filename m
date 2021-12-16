From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squirrel-sql: Add jtds as a driver.
Date: Thu, 16 Dec 2021 12:14:56 +0000
Message-ID: <147191.rc770485833@nixpkgs.nixlore.dev>
In-Reply-To: <147191.patch.b0404e6696d0@nixpkgs.nixlore.dev>
References: <147191@nixpkgs.nixlore.dev> <147191.patch.b0404e6696d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147191#discussion_r770485833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mssql/jdbc/jtds.nix b/pkgs/servers/sql/mssql/jdbc/jtds.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  nativeBuildInputs = [ unzip ];
> +
> +  meta = with lib; {
> +    description = "Pure Java (type 4) JDBC 3.0 driver for Microsoft SQL Server";
> +    homepage = "http://jtds.sourceforge.net/";
> +    license = licenses.lgpl21;
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = platforms.unix;
```
not required with line 21.

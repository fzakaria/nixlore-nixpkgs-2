From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snowsql: 1.2.23 -> 1.2.26
Date: Mon, 08 May 2023 12:57:22 +0000
Message-ID: <230504.rc1187415796@nixpkgs.nixlore.dev>
In-Reply-To: <230504.patch.d887d55f0975@nixpkgs.nixlore.dev>
References: <230504@nixpkgs.nixlore.dev> <230504.patch.d887d55f0975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230504#discussion_r1187415796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/snowsql/default.nix b/pkgs/applications/misc/snowsql/default.nix
> @@ -5,22 +5,22 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "snowsql";
>    majorVersion = "1.2";
> -  version = "${majorVersion}.23";
> +  version = "${majorVersion}.26";
>  
>    src = fetchurl {
>      url = "https://sfc-repo.snowflakecomputing.com/snowsql/bootstrap/${majorVersion}/linux_x86_64/snowflake-snowsql-${version}-1.x86_64.rpm";

```suggestion
    url = "https://sfc-repo.snowflakecomputing.com/snowsql/bootstrap/${lib.versions.majorMinor version}/linux_x86_64/snowflake-snowsql-${version}-1.x86_64.rpm";
```

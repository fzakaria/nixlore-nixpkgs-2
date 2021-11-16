From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jboss-mysql-jdbc: remove build.sh
Date: Tue, 16 Nov 2021 15:34:08 +0000
Message-ID: <146253.rc750396418@nixpkgs.nixlore.dev>
In-Reply-To: <146253.patch.1e498cb0286c@nixpkgs.nixlore.dev>
References: <146253@nixpkgs.nixlore.dev> <146253.patch.1e498cb0286c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146253#discussion_r750396418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/jboss/jdbc/mysql/default.nix b/pkgs/servers/http/jboss/jdbc/mysql/default.nix
> @@ -2,11 +2,18 @@
>  
>  stdenv.mkDerivation {
>    pname = "jboss-mysql-jdbc";
> +  version = mysql_jdbc.version;

```suggestion
  inherit (mysql_jdbc) version;
```

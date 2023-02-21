From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.oracledb: init at 1.2.2
Date: Tue, 21 Feb 2023 12:35:59 +0000
Message-ID: <217491.rc1112993874@nixpkgs.nixlore.dev>
In-Reply-To: <217491.patch.a0c476cbeb80@nixpkgs.nixlore.dev>
References: <217491@nixpkgs.nixlore.dev> <217491.patch.a0c476cbeb80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217491#discussion_r1112993874
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oracledb/default.nix b/pkgs/development/python-modules/oracledb/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "oracledb"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python driver for Oracle Database";
> +    homepage = "https://oracle.github.io/python-oracledb";

Will allow some tools to show the changelog in the future.

```suggestion
    homepage = "https://oracle.github.io/python-oracledb";
    changelog = "https://github.com/oracle/python-oracledb/blob/v${version}/doc/src/release_notes.rst";
```

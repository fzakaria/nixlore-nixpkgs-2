From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-sql-cli: init at 0.1.4
Date: Tue, 13 Sep 2022 09:07:43 +0000
Message-ID: <189855.rc969354286@nixpkgs.nixlore.dev>
In-Reply-To: <189855.r1105413135@nixpkgs.nixlore.dev>
References: <189855@nixpkgs.nixlore.dev> <189855.r1105413135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189855#discussion_r969354286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/databricks-sql-cli/default.nix b/pkgs/development/python-modules/databricks-sql-cli/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    sha256 = "sha256-gr7LJfnvIu2Jf1XgILqfZoi8CbXeQyq0g1wLEBa5TPM=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/databricks/databricks-sql-cli/pull/37.patch";
> +      sha256 = "sha256-W8iPXl6JXLG30YFSRyZ1FvoD+x6YNp2GHYcHxBgtkZY=";
> +    })

```suggestion
```
This can be done with substituteInPlace and the lock file is unused by us so it should be excluded anyway.

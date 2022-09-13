From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-sql-cli: init at 0.1.4
Date: Tue, 13 Sep 2022 09:06:54 +0000
Message-ID: <189855.rc969353248@nixpkgs.nixlore.dev>
In-Reply-To: <189855.r1105413135@nixpkgs.nixlore.dev>
References: <189855@nixpkgs.nixlore.dev> <189855.r1105413135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189855#discussion_r969353248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/databricks-sql-cli/default.nix b/pkgs/development/python-modules/databricks-sql-cli/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/databricks/databricks-sql-cli/pull/37.patch";
> +      sha256 = "sha256-W8iPXl6JXLG30YFSRyZ1FvoD+x6YNp2GHYcHxBgtkZY=";
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/databricks/databricks-sql-cli/pull/38.patch";

```suggestion
    # https://github.com/databricks/databricks-sql-cli/pull/38
    (fetchpatch {
      url = "https://github.com/databricks/databricks-sql-cli/commit/fc294e00819b6966f1605e5c1ce654473510aefe.patch";
```

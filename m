From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pgadmin4: init at 5.4
Date: Mon, 05 Jul 2021 22:12:32 +0000
Message-ID: <128986.rc664141137@nixpkgs.nixlore.dev>
In-Reply-To: <128986.patch.1ead8774f925@nixpkgs.nixlore.dev>
References: <128986@nixpkgs.nixlore.dev> <128986.patch.1ead8774f925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128986#discussion_r664141137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +, fetchurl
> +, zlib
> +, python3Packages
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "pgadmin";
> +  version = "5.4";

```suggestion
  version = "5.4";
  format = "other";
```

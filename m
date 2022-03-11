From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dbx: 0.4.1
Date: Fri, 11 Mar 2022 22:53:47 +0000
Message-ID: <163709.rc825177207@nixpkgs.nixlore.dev>
In-Reply-To: <163709.patch.2f47c9b23db5@nixpkgs.nixlore.dev>
References: <163709@nixpkgs.nixlore.dev> <163709.patch.2f47c9b23db5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163709#discussion_r825177207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbx/default.nix b/pkgs/development/python-modules/dbx/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    homepage = "https://github.com/databrickslabs/dbx";
> +    description = "CLI tool for advanced Databricks jobs management";
> +    license = {
> +      fullName = "DataBricks eXtensions aka dbx License";
> +      url = "https://github.com/databrickslabs/dbx/blob/743b579a4ac44531f764c6e522dbe5a81a7dc0e4/LICENSE";
> +      free = false;
> +      redistributable = false;
> +    };

Please move this where all other licenses are.

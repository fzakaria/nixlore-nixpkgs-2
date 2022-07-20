From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dbx: 0.5.0
Date: Wed, 20 Jul 2022 16:08:58 +0000
Message-ID: <182217.rc925802189@nixpkgs.nixlore.dev>
In-Reply-To: <182217.patch.b079da4c56a4@nixpkgs.nixlore.dev>
References: <182217@nixpkgs.nixlore.dev> <182217.patch.b079da4c56a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182217#discussion_r925802189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -520,6 +520,13 @@ in mkLicense lset) ({
> [...]
>    };
>  
> +  databricks-dbx = {
> +      fullName = "DataBricks eXtensions aka dbx License";
> +      url = "https://github.com/databrickslabs/dbx/blob/743b579a4ac44531f764c6e522dbe5a81a7dc0e4/LICENSE";
> +      free = false;
> +      redistributable = false;
> +    };

Please use 2 spaces to intend.

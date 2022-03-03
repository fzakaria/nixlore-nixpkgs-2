From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune.cr: init at unstable-2021-11-12
Date: Thu, 03 Mar 2022 01:34:20 +0000
Message-ID: <162522.rc818242254@nixpkgs.nixlore.dev>
In-Reply-To: <162522.patch.2b0cf6d5d42d@nixpkgs.nixlore.dev>
References: <162522@nixpkgs.nixlore.dev> <162522.patch.2b0cf6d5d42d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162522#discussion_r818242254
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kakoune-cr/default.nix b/pkgs/tools/misc/kakoune-cr/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    owner = "alexherbo2";
> +    rev = "43d4276e1d173839f335ff60f205b89705892e00";
> +    hash = "sha256-xFrxbnZl/49vGKdkESPa6LpK0ckq4Jv5GNLL/G0qA1w=";
> +  };
> +
> +  propagatedUserEnvPkgs = [ jq ];
> +
> +  crystalBinaries.kcr.src = "src/main.cr";

You don't need this with `format = "shards";`

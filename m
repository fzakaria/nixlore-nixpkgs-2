From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Thu, 08 Apr 2021 20:17:26 +0000
Message-ID: <116578.rc610067715@nixpkgs.nixlore.dev>
In-Reply-To: <116578.rc610027019@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.rc610027019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r610067715
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/node-red.nix b/nixos/modules/services/web-apps/node-red.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +    userDir = mkOption {
> +      type = types.path;
> +      default = "/var/lib/node-red";
> +      description = "the directory to store all user data, such as flow and credential files and all library data.";
> +    };
> +
> +    safe = mkOption {

1c57642c6e66227cbb20ecc6e6a8f1180765ada0

The intent is to allow people to launch node-red in safe mode, if needed. This should solve it.

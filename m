From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Mon, 26 Jul 2021 19:12:18 +0000
Message-ID: <116578.rc676873808@nixpkgs.nixlore.dev>
In-Reply-To: <116578.rc610026155@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.rc610026155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r676873808
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/node-red.nix b/nixos/modules/services/web-apps/node-red.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +    port = mkOption {
> +      type = types.port;
> +      default = 1880;
> +      description = "Listening port.";
> +    };
> +
> +    userDir = mkOption {

Have I corrected this with this commit @aanderse?

cd7284d

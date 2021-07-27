From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Tue, 27 Jul 2021 13:49:40 +0000
Message-ID: <116578.rc677468877@nixpkgs.nixlore.dev>
In-Reply-To: <116578.rc677081062@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.rc677081062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r677468877
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/node-red.nix b/nixos/modules/services/web-apps/node-red.nix
> @@ -0,0 +1,112 @@
> [...]
> +    };
> +
> +    user = mkOption {
> +      type = types.str;
> +      default = defaultUser;
> +      description = ''
> +        Node-RED will be run under this user (user will be created if it doesn't exist.
> +        This can be your user name).

Has the latest commit addressed your feedback? 7801b79

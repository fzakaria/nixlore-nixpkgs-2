From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/node-red: add module
Date: Thu, 08 Apr 2021 19:43:12 +0000
Message-ID: <116578.rc610042905@nixpkgs.nixlore.dev>
In-Reply-To: <116578.rc610026155@nixpkgs.nixlore.dev>
References: <116578@nixpkgs.nixlore.dev> <116578.rc610026155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116578#discussion_r610042905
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

> What is going to happen if the sysadmin changes this value?

What do you mean by this? Can you give me an example of sysadmins changing this value?
 
Most services in NixOS have the option to declare where the state is stored, why should this be any different?

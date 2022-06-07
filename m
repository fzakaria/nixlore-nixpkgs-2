From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Tue, 07 Jun 2022 15:40:52 +0000
Message-ID: <170953.rc891395215@nixpkgs.nixlore.dev>
In-Reply-To: <170953.rc890924304@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev> <170953.rc890924304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r891395215
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,291 @@
> [...]
> +      allowedTCPPorts = [ cfg.port ];
> +    };
> +
> +    users = {
> +      users.${cfg.user} = {
> +        inherit (cfg) group;
> +        home = cfg.dataDir;
> +        createHome = true;

![image](https://user-images.githubusercontent.com/5727578/172423126-5fad4a6d-3108-480c-9eb9-fa54516ac6c8.png)

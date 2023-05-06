From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Sat, 06 May 2023 19:13:15 +0000
Message-ID: <230380.rc1186735734@nixpkgs.nixlore.dev>
In-Reply-To: <230380.rc1186735301@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev> <230380.rc1186735301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1186735734
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js-server.nix b/nixos/modules/services/home-automation/zwave-js-server.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +    users.users."${cfg.user}" = {
> +      isSystemUser = true;
> +      inherit (cfg) group;
> +      extraGroups = [ "dialout" ];
> +    };
> +
> +    users.groups."${cfg.group}" = {};

I don't have much experience with writing modules, I'll take a look, thanks.

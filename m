From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alps: init module
Date: Sun, 17 Jul 2022 02:08:31 +0000
Message-ID: <180598.rc922759085@nixpkgs.nixlore.dev>
In-Reply-To: <180598.rc916748117@nixpkgs.nixlore.dev>
References: <180598@nixpkgs.nixlore.dev> <180598.rc916748117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180598#discussion_r922759085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alps.nix b/nixos/modules/services/web-apps/alps.nix
> @@ -0,0 +1,99 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.alps = {
> +      description = "alps is a simple and extensible webmail.";
> +      documentation = [ "https://git.sr.ht/~migadu/alps" ];
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" ];

Yes but usually both are added

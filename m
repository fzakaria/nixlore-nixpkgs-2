From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playerctl: add daemon service
Date: Fri, 11 Nov 2022 10:43:10 +0000
Message-ID: <200654.rc1020102032@nixpkgs.nixlore.dev>
In-Reply-To: <200654.patch.14422223df36@nixpkgs.nixlore.dev>
References: <200654@nixpkgs.nixlore.dev> <200654.patch.14422223df36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200654#discussion_r1020102032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/playerctld.nix b/nixos/modules/services/desktops/playerctld.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +    services.playerctld = {
> +
> +      enable = mkEnableOption (lib.mdDoc "Enable the playerctld daemon.");
> +
> +    };
> +
> +  };

```suggestion
  options = {
    services.playerctld.enable = mkEnableOption (lib.mdDoc "Enable the playerctld daemon.");
  };
```

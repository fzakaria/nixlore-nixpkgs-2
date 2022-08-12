From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tautulli: add option to open firewall
Date: Fri, 12 Aug 2022 00:39:13 +0000
Message-ID: <168465.rc944036963@nixpkgs.nixlore.dev>
In-Reply-To: <168465.patch.d120dd0a0f21@nixpkgs.nixlore.dev>
References: <168465@nixpkgs.nixlore.dev> <168465.patch.d120dd0a0f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168465#discussion_r944036963
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tautulli.nix b/nixos/modules/services/misc/tautulli.nix
> @@ -32,6 +32,12 @@ in
>          description = lib.mdDoc "TCP port where Tautulli listens.";
>        };
>  
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Open ports in the firewall for Tautulli.";

```suggestion
        description = lib.mdDoc "Open ports in the firewall for Tautulli.";
```

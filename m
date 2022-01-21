From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-meet and prosody Added ownerallowkick patch and all_owners module
Date: Fri, 21 Jan 2022 01:54:40 +0000
Message-ID: <155755.rc789282449@nixpkgs.nixlore.dev>
In-Reply-To: <155755.patch.2411e6eecda2@nixpkgs.nixlore.dev>
References: <155755@nixpkgs.nixlore.dev> <155755.patch.2411e6eecda2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155755#discussion_r789282449
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -169,12 +169,33 @@ in
> [...]
>      };
> +
> +    prosody.withOwnerAllowKickPatch = mkOption {
> +      type = bool;
> +      default = false ;
> +      description = ''
> +       Patch prosody wit muc_owner_allow_kick.patch
> +        '';

```suggestion
      default = false;
      description = ''
       Patch prosody with muc_owner_allow_kick.patch
      '';
```

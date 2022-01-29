From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-meet and prosody Added ownerallowkick patch and all_owners module
Date: Sat, 29 Jan 2022 11:11:47 +0000
Message-ID: <155755.rc795040860@nixpkgs.nixlore.dev>
In-Reply-To: <155755.patch.2411e6eecda2@nixpkgs.nixlore.dev>
References: <155755@nixpkgs.nixlore.dev> <155755.patch.2411e6eecda2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155755#discussion_r795040860
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -169,12 +169,33 @@ in
> [...]
>        '';
>      };
> +
> +    prosody.withOwnerAllowKickPatch = mkOption {
> +      type = bool;
> +      default = false;
> +      description = ''
> +       Patch prosody with muc_owner_allow_kick.patch

```suggestion
       Patch prosody with muc_owner_allow_kick.patch. This patch will allow MUC owners to kick each other.

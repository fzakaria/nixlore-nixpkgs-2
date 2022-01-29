From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-meet and prosody Added ownerallowkick patch and all_owners module
Date: Sat, 29 Jan 2022 11:16:51 +0000
Message-ID: <155755.rc795041365@nixpkgs.nixlore.dev>
In-Reply-To: <155755.patch.2411e6eecda2@nixpkgs.nixlore.dev>
References: <155755@nixpkgs.nixlore.dev> <155755.patch.2411e6eecda2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155755#discussion_r795041365
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -335,6 +335,14 @@ let
>            question can be created again.
>          '';
>        };
> +      allowners_muc = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Add module allowners, any user in chat is able to

```suggestion
          When enabled, any user in chat is able to
```

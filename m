From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pam: enable unlocking ZFS home dataset
Date: Sat, 29 Apr 2023 18:27:12 +0000
Message-ID: <228956.rc1181112560@nixpkgs.nixlore.dev>
In-Reply-To: <228956.patch.87cbaf7ce339@nixpkgs.nixlore.dev>
References: <228956@nixpkgs.nixlore.dev> <228956.patch.87cbaf7ce339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228956#discussion_r1181112560
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1202,6 +1222,34 @@ in
> [...]
> +      };
> +
> +      homes = mkOption {
> +        example = "rpool/home";
> +        default = "rpool/home";
> +        type = types.str;
> +        description = lib.mdDoc ''
> +          Prefix of home datasets. This value will be contacenated with

```suggestion
          Prefix of home datasets. This value will be concatenated with
```

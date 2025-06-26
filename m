From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/gitea: add nginx configuration
Date: Thu, 26 Jun 2025 15:37:35 +0000
Message-ID: <218020.rc2169360343@nixpkgs.nixlore.dev>
In-Reply-To: <218020.patch.f39ed76034fc@nixpkgs.nixlore.dev>
References: <218020@nixpkgs.nixlore.dev> <218020.patch.f39ed76034fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218020#discussion_r2169360343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -383,6 +390,22 @@ in
> [...]
> +      };
> +
> +      maxUploadSize = lib.mkOption {
> +        type = lib.types.int;
> +        default = 512;
> +        description = ''
> +          Maximum supported size for a file upload in MiB. Maximum HTTP body
> +          size is set to this value for nginx. it affects attachment uploading,

```suggestion
          size is set to this value for nginx. It affects attachment uploading,
```

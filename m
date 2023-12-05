From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] castopod: 1.6.4 -> 1.6.5, some fixes
Date: Tue, 05 Dec 2023 20:02:22 +0000
Message-ID: <260518.rc1416214980@nixpkgs.nixlore.dev>
In-Reply-To: <260518.patch.0e11437ef8eb@nixpkgs.nixlore.dev>
References: <260518@nixpkgs.nixlore.dev> <260518.patch.0e11437ef8eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260518#discussion_r1416214980
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/castopod.nix b/nixos/modules/services/web-apps/castopod.nix
> @@ -111,6 +119,18 @@ in
> [...]
> +        default = 512;
> +        description = lib.mdDoc ''
> +          Maximum supported size for a file upload in MiB. Maximum HTTP body
> +          size is set to this value for nginx and PHP (because castopod doesn't
> +          support chunked uploads yet:
> +          https://code.castopod.org/adaures/castopod/-/issues/330). Note, that
> +          practical upload size limit is smaller. For example, with 512 MiB
> +          setting - around 500 MiB is possible.

```suggestion
          https://code.castopod.org/adaures/castopod/-/issues/330).
          
          Note, that practical upload size limit is smaller. For example, with 512 MiB
          setting, around 500 MiB is possible.
```

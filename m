From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: support --no-root-password
Date: Tue, 05 Oct 2021 21:54:28 +0000
Message-ID: <140512.rc722735303@nixpkgs.nixlore.dev>
In-Reply-To: <140512.patch.6cfd23fa0b30@nixpkgs.nixlore.dev>
References: <140512@nixpkgs.nixlore.dev> <140512.patch.6cfd23fa0b30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140512#discussion_r722735303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -58,7 +58,7 @@ while [ "$#" -gt 0 ]; do
>          --no-channel-copy)
>              noChannelCopy=1
>              ;;
> -        --no-root-passwd)
> +        --no-root-password|no-root-passwd)

```suggestion
        --no-root-password|--no-root-passwd)
```

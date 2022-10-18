From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Tue, 18 Oct 2022 17:46:48 +0000
Message-ID: <191665.rc998541073@nixpkgs.nixlore.dev>
In-Reply-To: <191665@nixpkgs.nixlore.dev>
References: <191665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191665#discussion_r998541073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/makediskimage.section.md b/doc/builders/images/makediskimage.section.md
> @@ -0,0 +1,180 @@
> [...]
> +- the current nixpkgs can be realized as a channel in the disk image, which will change the hash of the image when the sources are updated ;
> +- additional store paths can be provided through `additionalPaths`
> +
> +Images are **NOT** deterministic, please do not hesitate to try to fix this, source of determinisms are (not exhaustive) :
> +
> +- bootloader installation have timestamps ;
> +- SQLite Nix store database contain registration times ;
> +- UIDs / GIDs Nix mappings are in a non-deterministic order ;

```suggestion
```
that should be fixed soon by a PR of mine

From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added support for TPM to OVMF
Date: Mon, 11 Oct 2021 14:49:47 +0000
Message-ID: <141236.rc726188033@nixpkgs.nixlore.dev>
In-Reply-To: <141236.patch.0b92261d6a9d@nixpkgs.nixlore.dev>
References: <141236@nixpkgs.nixlore.dev> <141236.patch.0b92261d6a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141236#discussion_r726188033
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -32,7 +33,8 @@ edk2.mkDerivation projectDscPath {
>    buildFlags =
>      lib.optional secureBoot "-DSECURE_BOOT_ENABLE=TRUE"

```suggestion
    lib.optional secureBoot "-D SECURE_BOOT_ENABLE=TRUE"
```

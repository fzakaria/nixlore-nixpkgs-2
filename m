From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd-efi: init at 1.1, fwupd: 1.5.12 -> 1.7.1
Date: Fri, 13 Aug 2021 15:05:05 +0000
Message-ID: <133550.rc688584429@nixpkgs.nixlore.dev>
In-Reply-To: <133550.patch.2b3c8211f7af@nixpkgs.nixlore.dev>
References: <133550@nixpkgs.nixlore.dev> <133550.patch.2b3c8211f7af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133550#discussion_r688584429
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd-efi/default.nix b/pkgs/os-specific/linux/firmware/fwupd-efi/default.nix
> @@ -0,0 +1,55 @@
> +{ lib, stdenv

```suggestion
{ lib
, stdenv
```
that is a leftover from a treewide change. Please don't adapt it.

From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] CODEOWNERS: add @NixOS/systemd for systemd files
Date: Mon, 21 Mar 2022 21:12:30 +0000
Message-ID: <164850.rc831546968@nixpkgs.nixlore.dev>
In-Reply-To: <164850.patch.7c44799cd524@nixpkgs.nixlore.dev>
References: <164850@nixpkgs.nixlore.dev> <164850.patch.7c44799cd524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164850#discussion_r831546968
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -77,6 +77,12 @@
>  # NixOS integration test driver
>  /nixos/lib/test-driver  @tfc
>  
> +# Systemd
> +/nixos/modules/boot/systemd.nix      @NixOS/systemd @Kloenk
> +/nixos/modules/boot/systemd-*.nix    @NixOS/systemd @Kloenk
> +/nixos/lib/systemd-*.nix             @NixOS/systemd @Kloenk
> +/pkgs/os-specific/linux/systemd      @NixOS/systemd @Kloenk

They don't have write access so there isn't any point in adding them here. I'd end up removing them as part of https://github.com/NixOS/nixpkgs/pull/162044 anyway.

If they get commit access in the future they can just be re-added to the `systemd` team.

```suggestion
/nixos/modules/boot/systemd.nix      @NixOS/systemd
/nixos/modules/boot/systemd-*.nix    @NixOS/systemd
/nixos/lib/systemd-*.nix             @NixOS/systemd
/pkgs/os-specific/linux/systemd      @NixOS/systemd
```

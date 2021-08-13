From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd-efi: init at 1.1, fwupd: 1.5.12 -> 1.7.1
Date: Fri, 13 Aug 2021 11:48:34 +0000
Message-ID: <133550.rc688453100@nixpkgs.nixlore.dev>
In-Reply-To: <133550.patch.0b546fc53f64@nixpkgs.nixlore.dev>
References: <133550@nixpkgs.nixlore.dev> <133550.patch.0b546fc53f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133550#discussion_r688453100
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -165,12 +166,13 @@ let
>        pango
>        tpm2-tss
>        efivar

`pillow`, `help2man`, `gnu-efi`, `cairo`, `freetype` and `fontconfig` might not be needed any more.

[`1.5.12...1.6.0`](https://github.com/fwupd/fwupd/compare/1.5.12...1.6.0#diff-30d8f6be6320feeacf686be94f48c70869b52630e01ea625f0f15adc0d57c3e4L349-L355)

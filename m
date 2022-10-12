From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mac-fdisk & pdisk: init
Date: Wed, 12 Oct 2022 18:58:24 +0000
Message-ID: <193551.rc993801340@nixpkgs.nixlore.dev>
In-Reply-To: <193551.patch.24c428a583ed@nixpkgs.nixlore.dev>
References: <193551@nixpkgs.nixlore.dev> <193551.patch.24c428a583ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193551#discussion_r993801340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/mac-fdisk/default.nix b/pkgs/tools/system/mac-fdisk/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    description = "68K and PowerPC Mac disk partitioning utility, Adélie Linux version";
> +    homepage = "https://git.adelielinux.org/adelie/packages/-/tree/master/user/mac-fdisk";
> +    license = with licenses; [
> +      hpnd # original license statements seems to match this
> +      gpl2Only # marked as such by many distros, Debian added this to manpages, unsure if Only or Plus
> +    ];
> +    maintainers = with maintainers; [ OPNA2608 ];
> +    platforms = platforms.linux; # this seems to have Mac OS support, but not macOS support. unsure about BSDs

Mac OS? macOS? What's the difference?

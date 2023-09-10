From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sleek-grub-theme: init at unstable-2022-06-04
Date: Sun, 10 Sep 2023 08:35:40 +0000
Message-ID: <254329.rc1320723057@nixpkgs.nixlore.dev>
In-Reply-To: <254329.rc1320691993@nixpkgs.nixlore.dev>
References: <254329@nixpkgs.nixlore.dev> <254329.rc1320691993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254329#discussion_r1320723057
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sleek-grub-theme/package.nix b/pkgs/by-name/sl/sleek-grub-theme/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    cp -r 'Sleek theme-dark'/sleek/* $out/
> +    sed -i "s/Grub Bootloader/${banner}/" $out/theme.txt
> +  '';
> +
> +  meta = {
> +    description = "Configurable, modern theme for the GRUB bootloader, containing backgrounds, icons, fonts and styling";
> +    homepage = "https://github.com/sandesh236/sleek--themes";
> +    license = lib.licenses.gpl3;

Sorry, I double checked it , it's mit, and I fixed it.

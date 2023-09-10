From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sleek-grub-theme: init at unstable-2022-06-04
Date: Sun, 10 Sep 2023 04:53:29 +0000
Message-ID: <254329.rc1320691993@nixpkgs.nixlore.dev>
In-Reply-To: <254329.patch.cb5c388d491a@nixpkgs.nixlore.dev>
References: <254329@nixpkgs.nixlore.dev> <254329.patch.cb5c388d491a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254329#discussion_r1320691993
X-GitHub-Login: dotlambda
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

`gpl3Plus` or `gpl3Only`?

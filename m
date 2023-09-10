From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sleek-grub-theme: init at unstable-2022-06-04
Date: Sun, 10 Sep 2023 10:32:11 +0000
Message-ID: <254329.rc1320742329@nixpkgs.nixlore.dev>
In-Reply-To: <254329.patch.cb5c388d491a@nixpkgs.nixlore.dev>
References: <254329@nixpkgs.nixlore.dev> <254329.patch.cb5c388d491a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254329#discussion_r1320742329
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sleek-grub-theme/package.nix b/pkgs/by-name/sl/sleek-grub-theme/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    cp -r 'Sleek theme-${style}'/sleek/* $out/
> +    sed -i "s/Grub Bootloader/${banner}/" $out/theme.txt
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "sleek Grub bootloader themes, support dark,light,orange,bigSur styles";

From [Nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#var-meta-description):
> Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does.

From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sleek-grub-theme: init at unstable-2022-06-04
Date: Tue, 12 Sep 2023 07:32:56 +0000
Message-ID: <254329.rc1322575719@nixpkgs.nixlore.dev>
In-Reply-To: <254329.rc1322412872@nixpkgs.nixlore.dev>
References: <254329@nixpkgs.nixlore.dev> <254329.rc1322412872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254329#discussion_r1322575719
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sleek-grub-theme/package.nix b/pkgs/by-name/sl/sleek-grub-theme/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Grub bootloader themes, contains light/dark/orange/bigSur styles";
> +    homepage = "https://github.com/sandesh236/sleek--themes";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ luochen1990 ];

Found some related tings:  https://sites.google.com/a/puredarwin.org/puredarwin/developers/booting/grub2

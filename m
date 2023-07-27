From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6Packages.qt6gtk2: init at 0.2
Date: Thu, 27 Jul 2023 18:06:58 +0000
Message-ID: <245571.rc1276647217@nixpkgs.nixlore.dev>
In-Reply-To: <245571.patch.415cd9298ded@nixpkgs.nixlore.dev>
References: <245571@nixpkgs.nixlore.dev> <245571.patch.415cd9298ded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245571#discussion_r1276647217
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qt6gtk2/default.nix b/pkgs/tools/misc/qt6gtk2/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "GTK+2.0 integration plugins for Qt6";
> +    license = lib.licenses.gpl2Plus;
> +    homepage = "https://github.com/trialuser02/qt6gtk2";
> +    platforms = lib.platforms.linux;

Can you add yourself as the maintainer?

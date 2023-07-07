From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expidus.file-manager: init at 0.1.2
Date: Fri, 07 Jul 2023 22:36:52 +0000
Message-ID: <237660.rc1256567959@nixpkgs.nixlore.dev>
In-Reply-To: <237660.rc1256557682@nixpkgs.nixlore.dev>
References: <237660@nixpkgs.nixlore.dev> <237660.rc1256557682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237660#discussion_r1256567959
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/expidus/file-manager/default.nix b/pkgs/desktops/expidus/file-manager/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    substituteInPlace "$out/share/applications/com.expidusos.file_manager.desktop" \
> +      --replace "Exec=file_manager" "Exec=$out/bin/expidus-file-manager" \
> +      --replace "Icon=com.expidusos.file_manager" "Icon=$out/share/icons/com.expidusos.file_manager.png"
> +  '';
> +
> +  disallowedReferences = [
> +    flutter
> +    flutter.unwrapped

Huh, didn't get that locally. I pushed a fix.

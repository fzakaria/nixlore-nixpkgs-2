From: "max-amb" <max-amb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alt-server: init at 0.0.5
Date: Sun, 30 Jul 2023 21:02:22 +0000
Message-ID: <246246.rc1278618444@nixpkgs.nixlore.dev>
In-Reply-To: <246246.rc1278618160@nixpkgs.nixlore.dev>
References: <246246@nixpkgs.nixlore.dev> <246246.rc1278618160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246246#discussion_r1278618444
X-GitHub-Login: max-amb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/alt-server/default.nix b/pkgs/tools/misc/alt-server/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/NyaMisty/AltServer-Linux";
> +    description = lib.mdDoc ''
> +        AltServer for AltStore, but on-device. Requires root privileges as well as running a custom anisette server currently.
> +    '';

Done!

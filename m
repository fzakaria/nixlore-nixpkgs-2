From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sat, 24 Jul 2021 23:18:52 +0000
Message-ID: <130380.rc676056183@nixpkgs.nixlore.dev>
In-Reply-To: <130380.patch.dc5ea0908da8@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev> <130380.patch.dc5ea0908da8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r676056183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/touchegg/default.nix b/pkgs/tools/inputmethods/touchegg/default.nix
> @@ -1,26 +1,41 @@
> [...]
> +  nativeBuildInputs = [ pkg-config cmake ];
> +
> +  meta = with lib; {
>      homepage = "https://github.com/JoseExposito/touchegg";
> -    description = "Macro binding for touch surfaces";
> -    license = lib.licenses.gpl2;
> -    platforms = lib.platforms.linux;
> +    description = "Linux multi-touch gesture recognizer";

Missing maintainer.

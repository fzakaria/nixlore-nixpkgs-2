From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sun, 25 Jul 2021 07:57:15 +0000
Message-ID: <130380.rc676103465@nixpkgs.nixlore.dev>
In-Reply-To: <130380.rc676056183@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev> <130380.rc676056183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r676103465
X-GitHub-Login: davidak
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

we can do that later in #121829, just add a comment there, so we don't forget it

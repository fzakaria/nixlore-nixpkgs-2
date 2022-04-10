From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add espeakup and pyttsx3 packages
Date: Sun, 10 Apr 2022 05:50:41 +0000
Message-ID: <168089.rc846717815@nixpkgs.nixlore.dev>
In-Reply-To: <168089.patch.70a72c0c4980@nixpkgs.nixlore.dev>
References: <168089@nixpkgs.nixlore.dev> <168089.patch.70a72c0c4980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168089#discussion_r846717815
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/espeakup/default.nix b/pkgs/applications/accessibility/espeakup/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildInputs = [ espeak-ng ];
> +
> +  mesonFlags = "-Dman=disabled";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/linux-speakup/espeakup";
> +    description = " a lightweight connector for espeak-ng and speakup";
> +    license = licenses.gpl3;

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.

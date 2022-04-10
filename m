From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add espeakup and pyttsx3 packages
Date: Sun, 10 Apr 2022 05:49:05 +0000
Message-ID: <168089.rc846717686@nixpkgs.nixlore.dev>
In-Reply-To: <168089.patch.70a72c0c4980@nixpkgs.nixlore.dev>
References: <168089@nixpkgs.nixlore.dev> <168089.patch.70a72c0c4980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168089#discussion_r846717686
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/espeakup/default.nix b/pkgs/applications/accessibility/espeakup/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  mesonFlags = "-Dman=disabled";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/linux-speakup/espeakup";
> +    description = " a lightweight connector for espeak-ng and speakup";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ ethindp ];

You need to add yourself to `maintainers/maintainer-list.nix` first.

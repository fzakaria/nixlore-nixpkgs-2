From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Plasma Mobile Gear: 21.05 -> 21.06 -> 21.07 -> 21.08
Date: Mon, 18 Oct 2021 20:07:28 +0000
Message-ID: <130151.rc731278884@nixpkgs.nixlore.dev>
In-Reply-To: <130151.rc730340770@nixpkgs.nixlore.dev>
References: <130151@nixpkgs.nixlore.dev> <130151.rc730340770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130151#discussion_r731278884
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/plasma-mobile/audiotube.nix b/pkgs/applications/plasma-mobile/audiotube.nix
> @@ -0,0 +1,61 @@
> [...]
> +    kcoreaddons
> +    kcrash
> +    ki18n
> +    kirigami2
> +    qtmultimedia
> +    qtquickcontrols2
> +    python3Packages.pybind11
> +    python3Packages.youtube-dl

Are you sure? `pybind11` I can see either way, I don't know where it runs.

But `youtube-dl` is used at runtime. That doesn't seem like it would go in `nativeBuildInputs`.

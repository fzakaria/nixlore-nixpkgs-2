From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuba: init at 0.1.0
Date: Mon, 27 Mar 2023 10:58:20 +0000
Message-ID: <222721.rc1149143624@nixpkgs.nixlore.dev>
In-Reply-To: <222721.patch.2b01458e66af@nixpkgs.nixlore.dev>
References: <222721@nixpkgs.nixlore.dev> <222721.patch.2b01458e66af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222721#discussion_r1149143624
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuba/default.nix b/pkgs/applications/misc/tuba/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +    vala
> +    python3
> +    wrapGAppsHook

Use wrapGAppsHook4 instead?

From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g4music: init at 2.4
Date: Mon, 14 Aug 2023 08:45:46 +0000
Message-ID: <242943.rc1293174293@nixpkgs.nixlore.dev>
In-Reply-To: <242943.patch.817353588ebd@nixpkgs.nixlore.dev>
References: <242943@nixpkgs.nixlore.dev> <242943.patch.817353588ebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242943#discussion_r1293174293
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/g4music/default.nix b/pkgs/applications/audio/g4music/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    desktop-file-utils
> +    meson
> +    ninja
> +    pkg-config
> +    vala
> +    wrapGAppsHook

should be `wrapGAppsHook4` since this is a gtk4 app

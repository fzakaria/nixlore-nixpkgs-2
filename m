From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mcpelauncher: init at 0.9.0
Date: Wed, 17 May 2023 16:41:19 +0000
Message-ID: <232256.rc1196799658@nixpkgs.nixlore.dev>
In-Reply-To: <232256.patch.e533151b5be9@nixpkgs.nixlore.dev>
References: <232256@nixpkgs.nixlore.dev> <232256.patch.e533151b5be9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232256#discussion_r1196799658
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mcpelauncher/client.nix b/pkgs/games/mcpelauncher/client.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    wrapQtAppsHook
> +  ];
> +
> +  buildInputs = [

Add `pulseaudio` for missing game music.

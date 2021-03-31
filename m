From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Miscellaneous metadata updates
Date: Wed, 31 Mar 2021 21:49:54 +0000
Message-ID: <118172.rc605243282@nixpkgs.nixlore.dev>
In-Reply-To: <118172.patch.20d6a29ba4c9@nixpkgs.nixlore.dev>
References: <118172@nixpkgs.nixlore.dev> <118172.patch.20d6a29ba4c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118172#discussion_r605243282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/alacritty/default.nix b/pkgs/applications/terminal-emulators/alacritty/default.nix
> @@ -131,5 +131,6 @@ rustPlatform.buildRustPackage rec {
>      license = licenses.asl20;
>      maintainers = with maintainers; [ Br1ght0ne mic92 cole-h ma27 ];
>      platforms = platforms.unix;
> +    changelog = "https://raw.githubusercontent.com/alacritty/alacritty/v${version}/CHANGELOG.md";

Please link github.com.

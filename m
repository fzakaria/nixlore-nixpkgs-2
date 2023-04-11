From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wezterm: 20230326-111934-3666303c -> 20230408-112425-69ae8472
Date: Tue, 11 Apr 2023 09:31:27 +0000
Message-ID: <225428.rc1162549551@nixpkgs.nixlore.dev>
In-Reply-To: <225428.patch.044ef569b8f2@nixpkgs.nixlore.dev>
References: <225428@nixpkgs.nixlore.dev> <225428.patch.044ef569b8f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225428#discussion_r1162549551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -136,6 +135,6 @@ rustPlatform.buildRustPackage rec {
>      description = "GPU-accelerated cross-platform terminal emulator and multiplexer written by @wez and implemented in Rust";
>      homepage = "https://wezfurlong.org/wezterm";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ SuperSandro2000 ];
> +    maintainers = with maintainers; [ SuperSandro2000 mimame ];

Do you have a darwin box?

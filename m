From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Miscellaneous metadata updates
Date: Wed, 31 Mar 2021 21:49:48 +0000
Message-ID: <118172.rc605243229@nixpkgs.nixlore.dev>
In-Reply-To: <118172.patch.b7e9cc4db986@nixpkgs.nixlore.dev>
References: <118172@nixpkgs.nixlore.dev> <118172.patch.b7e9cc4db986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118172#discussion_r605243229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/leftwm/default.nix b/pkgs/applications/window-managers/leftwm/default.nix
> @@ -32,5 +32,6 @@ rustPlatform.buildRustPackage rec {
>      license = licenses.mit;
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ mschneider ];
> +    changelog = "https://raw.githubusercontent.com/leftwm/leftwm/${version}/CHANGELOG";

Please link github.com.

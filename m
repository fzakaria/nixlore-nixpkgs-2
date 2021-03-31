From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Miscellaneous metadata updates
Date: Wed, 31 Mar 2021 21:49:59 +0000
Message-ID: <118172.rc605243330@nixpkgs.nixlore.dev>
In-Reply-To: <118172.patch.fd56ee796424@nixpkgs.nixlore.dev>
References: <118172@nixpkgs.nixlore.dev> <118172.patch.fd56ee796424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118172#discussion_r605243330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/amfora/default.nix b/pkgs/applications/networking/browsers/amfora/default.nix
> @@ -23,5 +23,6 @@ buildGoModule rec {
>      homepage = "https://github.com/makeworld-the-better-one/amfora";
>      license = with licenses; [ gpl3 ];
>      maintainers = with maintainers; [ deifactor ];
> +    changelog = "https://raw.githubusercontent.com/makeworld-the-better-one/amfora/v${version}/CHANGELOG.md";

Please link github.com.

From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discord: add option to install Vencord
Date: Mon, 08 May 2023 05:42:50 +0000
Message-ID: <229173.rc1187043897@nixpkgs.nixlore.dev>
In-Reply-To: <229173.patch.3f28fcef4215@nixpkgs.nixlore.dev>
References: <229173@nixpkgs.nixlore.dev> <229173.patch.3f28fcef4215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229173#discussion_r1187043897
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vencord/default.nix b/pkgs/misc/vencord/default.nix
> @@ -47,14 +48,16 @@ buildNpmPackage rec {
> [...]
>    '';
>  
>    meta = with lib; {
>      description = "Vencord web extension";
>      homepage = "https://github.com/Vendicated/Vencord";
>      license = licenses.gpl3Only;
> -    maintainers = with maintainers; [ FlafyDev NotAShelf ];
> +    maintainers = with maintainers; [ FlafyDev NotAShelf Scrumplex ];

Nit: This should be in its own commit

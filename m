From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord4: install desktop item and icons, optional libadwaita
Date: Sun, 11 Dec 2022 19:18:53 +0000
Message-ID: <205632.rc1045283988@nixpkgs.nixlore.dev>
In-Reply-To: <205632.patch.f2a5bc37a0d0@nixpkgs.nixlore.dev>
References: <205632@nixpkgs.nixlore.dev> <205632.patch.f2a5bc37a0d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205632#discussion_r1045283988
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gtkcord4/default.nix b/pkgs/applications/audio/gtkcord4/default.nix
> @@ -7,9 +7,11 @@
>  , graphene
>  , gtk4
>  , lib
> +, libadwaita
>  , pango
>  , pkg-config
>  , wrapGAppsHook4
> +, withLibadwaita ? false

can you move this up one? alphabetically`wi` comes before `wr`

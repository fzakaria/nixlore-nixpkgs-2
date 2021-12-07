From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: support cross-compilation
Date: Tue, 07 Dec 2021 17:56:08 +0000
Message-ID: <148618.rc764237831@nixpkgs.nixlore.dev>
In-Reply-To: <148618.rc762503203@nixpkgs.nixlore.dev>
References: <148618@nixpkgs.nixlore.dev> <148618.rc762503203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148618#discussion_r764237831
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -94,6 +101,8 @@ stdenv.mkDerivation rec {
>      pkg-config
>      python3
>      sassc
> +    wayland-scanner

Yes, it should.

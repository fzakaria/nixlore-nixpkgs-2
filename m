From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: init at 0.4.1
Date: Sun, 25 Apr 2021 09:19:24 +0000
Message-ID: <95225.rc619782141@nixpkgs.nixlore.dev>
In-Reply-To: <95225.rc619770347@nixpkgs.nixlore.dev>
References: <95225@nixpkgs.nixlore.dev> <95225.rc619770347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95225#discussion_r619782141
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +, vulkan-loader
> +, xorg
> +}:
> +
> +
> +stdenv.mkDerivation rec {
> +  pname = "mangohud${lib.optionalString stdenv.is32bit "_32"}";
> +  version = "0.4.1";

Versions newer than v4 won't work in Nixpkgs, see https://github.com/NixOS/nixpkgs/pull/95225#issuecomment-734643180 https://github.com/NixOS/nixpkgs/issues/101597

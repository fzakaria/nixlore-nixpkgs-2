From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sat, 17 Jul 2021 11:22:05 +0000
Message-ID: <130380.rc671681661@nixpkgs.nixlore.dev>
In-Reply-To: <130380.patch.0f4d3a87b46e@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev> <130380.patch.0f4d3a87b46e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r671681661
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/about/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/about/default.nix
> @@ -41,27 +44,17 @@ stdenv.mkDerivation rec {
> [...]
> -    (fetchpatch {
> -      url = "https://github.com/elementary/switchboard-plug-about/commit/653d131dc8fac10ae7523f2bf6b179ffffa9c0fd.patch";
> -      sha256 = "AsM49Dc9/yn2tG6fqjfedeOlDXUu+iEoyNUmNYLH+zE=";
> -    })
> -
>      (substituteAll {
>        src = ./fix-paths.patch;
>        inherit pciutils;

Can we drop `pciutils` now?

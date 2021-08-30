From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librsvg: fix cross
Date: Mon, 30 Aug 2021 20:54:46 +0000
Message-ID: <136231.rc698801522@nixpkgs.nixlore.dev>
In-Reply-To: <136231.patch.a8fa5769facd@nixpkgs.nixlore.dev>
References: <136231@nixpkgs.nixlore.dev> <136231.patch.a8fa5769facd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136231#discussion_r698801522
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
> @@ -47,6 +55,9 @@ stdenv.mkDerivation rec {
>      bzip2
>      pango
>      libintl
> +    vala

Huh? Vala is a compiler so I would expect it in native. And it depends on g-i, IIRC.

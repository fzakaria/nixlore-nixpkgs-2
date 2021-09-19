From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librsvg: fix cross
Date: Sun, 19 Sep 2021 18:29:37 +0000
Message-ID: <136231.rc711784381@nixpkgs.nixlore.dev>
In-Reply-To: <136231.rc698801522@nixpkgs.nixlore.dev>
References: <136231@nixpkgs.nixlore.dev> <136231.rc698801522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136231#discussion_r711784381
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
> @@ -47,6 +55,9 @@ stdenv.mkDerivation rec {
>      bzip2
>      pango
>      libintl
> +    vala

Oh, yes, thank you :)

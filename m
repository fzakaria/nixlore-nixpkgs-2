From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: add missing deps
Date: Sun, 17 Oct 2021 13:09:58 +0000
Message-ID: <141985.rc730413207@nixpkgs.nixlore.dev>
In-Reply-To: <141985.patch.9763f0b83f95@nixpkgs.nixlore.dev>
References: <141985@nixpkgs.nixlore.dev> <141985.patch.9763f0b83f95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141985#discussion_r730413207
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/clapper/default.nix b/pkgs/applications/video/clapper/default.nix
> @@ -55,6 +57,8 @@ stdenv.mkDerivation rec {
>      libadwaita
>      wayland
>      wayland-protocols
> +    appstream-glib

Shall we put this in `nativeBuildInputs`?

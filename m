From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-07-28
Date: Tue, 01 Aug 2023 20:07:33 +0000
Message-ID: <245935.rc1281103489@nixpkgs.nixlore.dev>
In-Reply-To: <245935.rc1281087570@nixpkgs.nixlore.dev>
References: <245935@nixpkgs.nixlore.dev> <245935.rc1281087570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245935#discussion_r1281103489
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/confy/default.nix b/pkgs/applications/misc/confy/default.nix
> @@ -34,7 +34,6 @@ stdenv.mkDerivation rec {
>    ];
>  
>    buildInputs = [
> -    gobject-introspection

Because kept in `nativeBuildInputs`.

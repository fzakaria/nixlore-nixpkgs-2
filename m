From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ventoy: 1.0.90 -> 1.0.91
Date: Wed, 12 Apr 2023 08:42:16 +0000
Message-ID: <225826.rc1163815230@nixpkgs.nixlore.dev>
In-Reply-To: <225826.patch.9aecd5e65ef2@nixpkgs.nixlore.dev>
References: <225826@nixpkgs.nixlore.dev> <225826.patch.9aecd5e65ef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225826#discussion_r1163815230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/ventoy/default.nix b/pkgs/tools/cd-dvd/ventoy/default.nix
> @@ -49,15 +49,15 @@ let
>    }.${stdenv.hostPlatform.system}
>      or (throw "Unsupported platform ${stdenv.hostPlatform.system}");
>  in
> -stdenv.mkDerivation (finalAttrs: {

The standard name is finalAttrs and not self

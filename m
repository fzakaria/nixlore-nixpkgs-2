From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caster-soundboard: init at unstable-2019-9-28
Date: Thu, 18 Jun 2020 00:29:21 +0000
Message-ID: <89714.rc441903799@nixpkgs.nixlore.dev>
In-Reply-To: <89714.patch.16cb4fe39ad2@nixpkgs.nixlore.dev>
References: <89714@nixpkgs.nixlore.dev> <89714.patch.16cb4fe39ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89714#discussion_r441903799
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/caster-soundboard/default.nix b/pkgs/applications/audio/caster-soundboard/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, mkDerivation
> +, qmake, qtmultimedia, gst_all_1 }:
> +
> +mkDerivation {
> +  name = "caster-soundboard";
> +  version = "unstable-2019-9-28";
> +  src = fetchFromGitHub {

```suggestion

   src = fetchFromGitHub {
```

a newline

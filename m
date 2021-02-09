From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaudec: init at 0.2.4
Date: Tue, 09 Feb 2021 00:07:12 +0000
Message-ID: <98876.rc572465258@nixpkgs.nixlore.dev>
In-Reply-To: <98876.patch.f65eae059661@nixpkgs.nixlore.dev>
References: <98876@nixpkgs.nixlore.dev> <98876.patch.f65eae059661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98876#discussion_r572465258
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libaudec/default.nix b/pkgs/development/libraries/libaudec/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub
> +, libsndfile, libsamplerate
> +, meson, ninja, pkgconfig

```suggestion
, meson, ninja, pkg-config
```

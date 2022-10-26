From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isabelle: 2021-1 -> 2022
Date: Wed, 26 Oct 2022 19:47:53 +0000
Message-ID: <191966.rc1006121698@nixpkgs.nixlore.dev>
In-Reply-To: <191966.patch.f6b110fb50d8@nixpkgs.nixlore.dev>
References: <191966@nixpkgs.nixlore.dev> <191966.patch.f6b110fb50d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191966#discussion_r1006121698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
> @@ -57,6 +63,12 @@ in stdenv.mkDerivation rec {
>      sourceRoot=${dirname}

This should use sourceRoot directly if possible and lib.optionalString

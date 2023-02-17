From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspellDicts: fix spanish-language dictionaries
Date: Fri, 17 Feb 2023 17:07:39 +0000
Message-ID: <196484.rc1110091713@nixpkgs.nixlore.dev>
In-Reply-To: <196484.patch.eddb6a1b6241@nixpkgs.nixlore.dev>
References: <196484@nixpkgs.nixlore.dev> <196484.patch.eddb6a1b6241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196484#discussion_r1110091713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -48,11 +48,11 @@ let
>        nativeBuildInputs = [ bash coreutils which zip unzip ];
>        patchPhase = ''

This could use postPatch otherwise patches does not work

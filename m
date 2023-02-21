From: "LuisChDev" <LuisChDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspellDicts: fix spanish-language dictionaries
Date: Tue, 21 Feb 2023 04:08:03 +0000
Message-ID: <196484.rc1112512270@nixpkgs.nixlore.dev>
In-Reply-To: <196484.rc1110091713@nixpkgs.nixlore.dev>
References: <196484@nixpkgs.nixlore.dev> <196484.rc1110091713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196484#discussion_r1112512270
X-GitHub-Login: LuisChDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -48,11 +48,11 @@ let
>        nativeBuildInputs = [ bash coreutils which zip unzip ];
>        patchPhase = ''

Do you mean moving the code there to `postPatch`?

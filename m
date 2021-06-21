From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{Unstable,Staging}: 6.10 -> 6.11
Date: Mon, 21 Jun 2021 08:55:56 +0000
Message-ID: <127627.rc655195870@nixpkgs.nixlore.dev>
In-Reply-To: <127627.patch.5341c6f548e8@nixpkgs.nixlore.dev>
References: <127627@nixpkgs.nixlore.dev> <127627.patch.5341c6f548e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127627#discussion_r655195870
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/sources.nix b/pkgs/misc/emulators/wine/sources.nix
> @@ -65,7 +65,7 @@ in rec {
>    staging = fetchFromGitHub rec {
>      # https://github.com/wine-staging/wine-staging/releases
>      inherit (unstable) version;
> -    sha256 = "sha256-nqXgJe2i1xDW1aCAmwFPshiUI2PtZ/S7p8Cq2ODMTQk=";

nixpkgs-review doesn't like this one it seems

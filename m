From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 2.1.15 -> 2.1.40 (fixes #112849) [DRAFT for others to pick up]
Date: Fri, 12 Feb 2021 18:09:48 +0000
Message-ID: <112921.rc575417928@nixpkgs.nixlore.dev>
In-Reply-To: <112921.patch.3c39704f5339@nixpkgs.nixlore.dev>
References: <112921@nixpkgs.nixlore.dev> <112921.patch.3c39704f5339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112921#discussion_r575417928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -111,37 +113,23 @@ buildPythonApplication rec {
>    patches = [
>      # Disable updated version check.
>      ./no-version-check.patch
> -    (fetchpatch {

Please remove fetchpatch from inputs.

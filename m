From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spin: enable darwin support
Date: Sun, 18 Apr 2021 17:10:21 +0000
Message-ID: <119809.rc615427252@nixpkgs.nixlore.dev>
In-Reply-To: <119809.patch.f20af76473ff@nixpkgs.nixlore.dev>
References: <119809@nixpkgs.nixlore.dev> <119809.patch.f20af76473ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119809#discussion_r615427252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/spin/default.nix b/pkgs/development/tools/analysis/spin/default.nix
> @@ -40,7 +40,7 @@ in stdenv.mkDerivation rec {
>      description = "Formal verification tool for distributed software systems";
>      homepage = "http://spinroot.com/";
>      license = licenses.free;
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

for next time: this could probably use platforms.unix.

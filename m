From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrogen: 1.0.1 -> 1.0.2
Date: Thu, 22 Apr 2021 06:51:43 +0000
Message-ID: <119500.rc618126204@nixpkgs.nixlore.dev>
In-Reply-To: <119500.rc617930804@nixpkgs.nixlore.dev>
References: <119500@nixpkgs.nixlore.dev> <119500.rc617930804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119500#discussion_r618126204
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hydrogen/default.nix b/pkgs/applications/audio/hydrogen/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Advanced drum machine";
>      homepage = "http://www.hydrogen-music.org";
> -    license = licenses.gpl2;
> +    license = licenses.gpl2Only;

Addressed in https://github.com/NixOS/nixpkgs/pull/120154

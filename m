From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] augustus: 1.4.1a -> 2.0.1
Date: Fri, 25 Dec 2020 02:21:56 +0000
Message-ID: <103826.rc548780891@nixpkgs.nixlore.dev>
In-Reply-To: <103826.patch.8992e8d5fcb4@nixpkgs.nixlore.dev>
References: <103826@nixpkgs.nixlore.dev> <103826.patch.8992e8d5fcb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103826#discussion_r548780891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/augustus/default.nix b/pkgs/games/augustus/default.nix
> @@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/Keriew/augustus";
>      license = licenses.agpl3;

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

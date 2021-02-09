From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseeffects: 4.8.4 -> 5.0.0, pulseeffects-legacy: init at 4.8.4
Date: Tue, 09 Feb 2021 22:29:54 +0000
Message-ID: <112591.rc573293562@nixpkgs.nixlore.dev>
In-Reply-To: <112591.patch.0949a103a620@nixpkgs.nixlore.dev>
References: <112591@nixpkgs.nixlore.dev> <112591.patch.0949a103a620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112591#discussion_r573293562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pulseeffects/default.nix b/pkgs/applications/audio/pulseeffects/default.nix
> @@ -45,13 +45,13 @@ let
>    ];
>  in stdenv.mkDerivation rec {
>    pname = "pulseeffects";
> -  version = "4.8.4";

Please put this into a separate commit.

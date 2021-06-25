From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seatd: rename from libseat; build binary too; enable embedded seatd in library
Date: Fri, 25 Jun 2021 10:21:46 +0000
Message-ID: <128051.rc658659829@nixpkgs.nixlore.dev>
In-Reply-To: <128051.patch.d5bcba77a36f@nixpkgs.nixlore.dev>
References: <128051@nixpkgs.nixlore.dev> <128051.patch.d5bcba77a36f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128051#discussion_r658659829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/seatd/default.nix b/pkgs/applications/misc/seatd/default.nix
> @@ -18,13 +19,13 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-JwlJLHkRgSRqfQEhXbzuFTmhxfbwKVdLICPbTDbC9M0=";
>    };
>  
> -  nativeBuildInputs = [ meson ninja pkg-config ];
> +  outputs = [ "bin" "out" ];

You are sure we do not want dev here, too?

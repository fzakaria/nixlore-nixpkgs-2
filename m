From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tqsl: add wrapGAppsHook
Date: Mon, 03 Jul 2023 13:18:31 +0000
Message-ID: <241056.rc1250883555@nixpkgs.nixlore.dev>
In-Reply-To: <241056.rc1250280494@nixpkgs.nixlore.dev>
References: <241056@nixpkgs.nixlore.dev> <241056.rc1250280494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241056#discussion_r1250883555
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/tqsl/default.nix b/pkgs/applications/radio/tqsl/default.nix
> @@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-UGPMp1mAarHWuLbZu2wWpjgCdf8ZKj0Mwkqp32U5/8w=";
>    };
>  
> -  nativeBuildInputs = [ cmake makeWrapper ];
> +  nativeBuildInputs = [ cmake makeWrapper wrapGAppsHook ];

Was not changed from original code. Did not want to change too much as still learning all of the nixifications.

As not being called I have updated the code to remove unused wrapper, and update db to lmdb.

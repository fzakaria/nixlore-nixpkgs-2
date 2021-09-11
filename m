From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma: #135934 follow-up corrections
Date: Sat, 11 Sep 2021 12:06:44 +0000
Message-ID: <137277.rc706605169@nixpkgs.nixlore.dev>
In-Reply-To: <137277.patch.464043876d67@nixpkgs.nixlore.dev>
References: <137277@nixpkgs.nixlore.dev> <137277.patch.464043876d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137277#discussion_r706605169
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/prisma-engines/default.nix b/pkgs/development/tools/database/prisma-engines/default.nix
> @@ -28,8 +28,6 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "sha256-BldEj8+tzY0dIA/fdrPLsFn3ZdfoGq6GsomCUhQBoLM=";
>  
> -  outputs = [ "out" "lib" "bin" ];

Why remove that?

From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-du: 0.3.3 -> 0.3.4
Date: Mon, 12 Apr 2021 19:30:19 +0000
Message-ID: <119243.rc611898325@nixpkgs.nixlore.dev>
In-Reply-To: <119243.rc611844201@nixpkgs.nixlore.dev>
References: <119243@nixpkgs.nixlore.dev> <119243.rc611844201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119243#discussion_r611898325
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-du/default.nix b/pkgs/tools/package-management/nix-du/default.nix
> @@ -21,10 +21,12 @@ rustPlatform.buildRustPackage rec {
>      nix
>    ] ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;

done

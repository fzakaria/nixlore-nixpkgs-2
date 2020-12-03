From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pax: init at 20201030
Date: Thu, 03 Dec 2020 17:04:22 +0000
Message-ID: <105802.rc535418116@nixpkgs.nixlore.dev>
In-Reply-To: <105802.rc535405902@nixpkgs.nixlore.dev>
References: <105802@nixpkgs.nixlore.dev> <105802.rc535405902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105802#discussion_r535418116
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3542,6 +3542,8 @@ in
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  pax = callPackage ../tools/archivers/pax {};

We have both variants in all-packages.nix, but I don't have a strong opinion about the number of spaces between empty braces.

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mumble: 1.4.287 -> 1.5.517
Date: Fri, 24 Mar 2023 17:18:38 +0000
Message-ID: <222373.rc1147866567@nixpkgs.nixlore.dev>
In-Reply-To: <222373.patch.3c4078333edf@nixpkgs.nixlore.dev>
References: <222373@nixpkgs.nixlore.dev> <222373.patch.3c4078333edf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222373#discussion_r1147866567
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23169,18 +23169,6 @@ with pkgs;
>      inherit lib pkgs qt5;
>    });
>  
> -  # TODO: remove once no package needs this anymore or together with OpenSSL 1.1
> -  # Current users: mumble, murmur
> -  qt5_openssl_1_1 = qt5.overrideScope (_: super: {

This should at least be replaced with a `throw` in `aliases.nix`

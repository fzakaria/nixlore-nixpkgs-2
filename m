From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsixel: 1.8.6 -> 1.10.1 (fix build + security)
Date: Sat, 18 Sep 2021 17:59:34 +0000
Message-ID: <138445.rc711621442@nixpkgs.nixlore.dev>
In-Reply-To: <138445.patch.86682241081f@nixpkgs.nixlore.dev>
References: <138445@nixpkgs.nixlore.dev> <138445.patch.86682241081f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138445#discussion_r711621442
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsixel/default.nix b/pkgs/development/libraries/libsixel/default.nix
> @@ -1,30 +1,45 @@
> [...]
> +    # through some other ways.
> +    "-Djpeg=disabled"
> +    "-Dpng=disabled"
> +  ];
>  
>    meta = with lib; {
>      description = "The SIXEL library for console graphics, and converter programs";
>      homepage = "http://saitoha.github.com/libsixel";

This is 404ing BTW.

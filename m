From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsixel: 1.8.6 -> 1.10.1 (fix build + security)
Date: Sun, 19 Sep 2021 09:38:49 +0000
Message-ID: <138445.rc711715691@nixpkgs.nixlore.dev>
In-Reply-To: <138445.rc711621442@nixpkgs.nixlore.dev>
References: <138445@nixpkgs.nixlore.dev> <138445.rc711621442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138445#discussion_r711715691
X-GitHub-Login: Mic92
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

Fixed.

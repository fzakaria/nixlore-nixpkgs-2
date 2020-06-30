From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkFont derivation for unified font packaging
Date: Tue, 30 Jun 2020 15:40:38 +0000
Message-ID: <91518.rc447783208@nixpkgs.nixlore.dev>
In-Reply-To: <91518.rc447697427@nixpkgs.nixlore.dev>
References: <91518@nixpkgs.nixlore.dev> <91518.rc447697427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91518#discussion_r447783208
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkfont.nix b/pkgs/build-support/mkfont.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +        install -v -m644 --target $fontdir -D "$filename"
> +      done
> +    done
> +  '';
> +  */
> +
> +  installPhase = ''

Looks like `.woff` and `.woff2` fonts aren't handled either.

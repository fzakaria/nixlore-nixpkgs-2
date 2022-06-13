From: "brhoades" <brhoades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngrok: 2.3.40 -> 3.0.4
Date: Mon, 13 Jun 2022 16:12:07 +0000
Message-ID: <168505.rc895901583@nixpkgs.nixlore.dev>
In-Reply-To: <168505.rc895567199@nixpkgs.nixlore.dev>
References: <168505@nixpkgs.nixlore.dev> <168505.rc895567199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168505#discussion_r895901583
X-GitHub-Login: brhoades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ngrok-3/default.nix b/pkgs/tools/networking/ngrok-3/default.nix
> @@ -42,6 +42,6 @@ stdenv.mkDerivation {
>      homepage = "https://ngrok.com/";
>      license = licenses.unfree;
>      platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
> -    maintainers = [ maintainers.bobvanderlinden ];
> +    maintainers = [ maintainers.bobvanderlinden maintainers.brodes ];
>    };

Done.

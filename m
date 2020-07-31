From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edukai: init at 4.0/edusong: init at 1.0/eduli: init at 3.0
Date: Fri, 31 Jul 2020 07:07:56 +0000
Message-ID: <93232.rc463441856@nixpkgs.nixlore.dev>
In-Reply-To: <93232.rc463097943@nixpkgs.nixlore.dev>
References: <93232@nixpkgs.nixlore.dev> <93232.rc463097943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93232#discussion_r463441856
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/edukai/default.nix b/pkgs/data/fonts/edukai/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/share/fonts/
> +    for font in ./*.ttf; do
> +      chmod 644 $font
> +      mv $font $out/share/fonts/
> +    done
> +  '';

Thanks a lot!
I added that line as `unzip` wasn't available by default when I wrote this.
I'll change them.

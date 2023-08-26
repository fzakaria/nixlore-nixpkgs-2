From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Init Blackmagic Decklink driver at 12.5
Date: Sat, 26 Aug 2023 18:52:16 +0000
Message-ID: <247042.rc1306553444@nixpkgs.nixlore.dev>
In-Reply-To: <247042.patch.9a1b7da56973@nixpkgs.nixlore.dev>
References: <247042@nixpkgs.nixlore.dev> <247042.patch.9a1b7da56973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247042#discussion_r1306553444
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/decklink/default.nix b/pkgs/os-specific/linux/decklink/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://www.blackmagicdesign.com/support/family/capture-and-playback";
> +    maintainers = [ maintainers.hexchen ];
> +    license = licenses.unfree;
> +    description = "Kernel module for the Blackmagic Design Decklink cards";
> +    platforms = platforms.linux;
> +  };

you should add meta.sourceProvenance

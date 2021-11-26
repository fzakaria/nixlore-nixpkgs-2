From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marp: update to 1.4.2
Date: Fri, 26 Nov 2021 11:48:57 +0000
Message-ID: <147311.rc757439564@nixpkgs.nixlore.dev>
In-Reply-To: <147311.patch.ff5c1610eff3@nixpkgs.nixlore.dev>
References: <147311@nixpkgs.nixlore.dev> <147311.patch.ff5c1610eff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147311#discussion_r757439564
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/marp/default.nix b/pkgs/applications/office/marp/default.nix
> @@ -1,37 +1,34 @@
> [...]
>    };
>  
>    unpackPhase = ''
> -    mkdir {locales,resources}
> -    tar --delay-directory-restore -xf $src
> -    chmod u+x {locales,resources}
> +    tar -xf $src
>    '';

Doesn't that work automatically?

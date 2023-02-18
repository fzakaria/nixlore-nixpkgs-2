From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge: init at 1.2.3
Date: Sat, 18 Feb 2023 16:01:00 +0000
Message-ID: <216311.rc1111054013@nixpkgs.nixlore.dev>
In-Reply-To: <216311.patch.053c4dea8ff0@nixpkgs.nixlore.dev>
References: <216311@nixpkgs.nixlore.dev> <216311.patch.053c4dea8ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216311#discussion_r1111054013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/clash-verge/default.nix b/pkgs/applications/networking/clash-verge/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    libayatana-appindicator
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -r usr $out
> +    cp -r usr/share $out/share
> +    ln -s $out/usr/bin/${pname} $out/bin/${pname}

Why don't we move $out/usr to $out?

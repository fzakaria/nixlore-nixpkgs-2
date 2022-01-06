From: "13r0ck" <13r0ck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popsicle: init at unstable-2021-12-20
Date: Thu, 06 Jan 2022 01:40:35 +0000
Message-ID: <152856.rc779246197@nixpkgs.nixlore.dev>
In-Reply-To: <152856.rc779226790@nixpkgs.nixlore.dev>
References: <152856@nixpkgs.nixlore.dev> <152856.rc779226790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152856#discussion_r779246197
X-GitHub-Login: 13r0ck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/popsicle/default.nix b/pkgs/tools/misc/popsicle/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    "PREFIX=${placeholder "out"}"
> +    "DESTDIR=${placeholder "out"}"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/usr/local/* $out
> +    rmdir $out/usr
> +  '';

No worries! Thank you!

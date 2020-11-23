From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yed: mark as broken if jre.gtk3 is not available
Date: Mon, 23 Nov 2020 18:31:20 +0000
Message-ID: <104698.rc528913121@nixpkgs.nixlore.dev>
In-Reply-To: <104698.patch.91e1cc12be1a@nixpkgs.nixlore.dev>
References: <104698@nixpkgs.nixlore.dev> <104698.patch.91e1cc12be1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104698#discussion_r528913121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/yed/default.nix b/pkgs/applications/graphics/yed/default.nix
> @@ -35,5 +35,6 @@ stdenv.mkDerivation rec {
>      description = "A powerful desktop application that can be used to quickly and effectively generate high-quality diagrams";
>      platforms = jre.meta.platforms;
>      maintainers = with maintainers; [ abbradar ];
> +    broken = !("gtk3" ? jre);

Not sure on the expression but that error is annoying on darwin.

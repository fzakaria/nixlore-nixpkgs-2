From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] R: 4.0.4 -> 4.1.0
Date: Tue, 27 Jul 2021 09:08:36 +0000
Message-ID: <127798.rc677264860@nixpkgs.nixlore.dev>
In-Reply-To: <127798.patch.a21caa7f193f@nixpkgs.nixlore.dev>
References: <127798@nixpkgs.nixlore.dev> <127798.patch.a21caa7f193f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127798#discussion_r677264860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
> @@ -30,7 +30,19 @@ stdenv.mkDerivation rec {
> [...]
> +       excludes = [ "tests/Pkgs/xDir/pkg/DESCRIPTION" ];
> +       sha256 = "sha256-iguLndCIuKuCxVCi/4NSu+9RzBx5JyeHx3K6IhpYshQ=";
> +    })
> +    (fetchpatch {
> +      name = "use-codetools-conditionally.patch";
> +      url = "https://github.com/wch/r-source/commit/7543c28b931db386bb254e58995973493f88e30d.patch";
> +      sha256 = "sha256-+yHXB5AItFyQjSxfogxk72DrSDGiBh7OiLYFxou6Xlk=";
> +    })

Those patches don't break anything when applied all the time, right?

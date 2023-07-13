From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kingstvis: init at 3.6.1
Date: Thu, 13 Jul 2023 20:05:29 +0000
Message-ID: <243315.rc1263005744@nixpkgs.nixlore.dev>
In-Reply-To: <243315.patch.183e7ca1b7dc@nixpkgs.nixlore.dev>
References: <243315@nixpkgs.nixlore.dev> <243315.patch.183e7ca1b7dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243315#discussion_r1263005744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kingstvis/default.nix b/pkgs/applications/science/electronics/kingstvis/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +      sha256 = "sha256-WWLlUm7031E8v5EVobXpNo9sURh+S4aVfmhDlWjK7qA=";
> +    };
> +
> +    dontBuild = true;
> +    installPhase = ''
> +      cp -R . $out
> +    '';
> +  });

If we are just unpacking the files, we could also inline this to avoid the extra derivation

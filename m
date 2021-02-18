From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimpPlugins.farbfeld: init at 2019-08-12
Date: Thu, 18 Feb 2021 19:39:25 +0000
Message-ID: <113585.rc578696379@nixpkgs.nixlore.dev>
In-Reply-To: <113585.patch.883d6ef6e982@nixpkgs.nixlore.dev>
References: <113585@nixpkgs.nixlore.dev> <113585.patch.883d6ef6e982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113585#discussion_r578696379
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
> @@ -81,6 +81,28 @@ in
> [...]
> +      sha256 = "1vmw7k773vrndmfffj0m503digdjmkpcqy2r3p3i5x0qw9vkkkc6";
> +    };
> +
> +    installPhase = ''
> +      installPlugin farbfeld
> +    '';
> +
> +    meta = {

Can you add yourself as a maintainer?

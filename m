From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json-plot: init at 1.1.12
Date: Tue, 01 Nov 2022 11:39:57 +0000
Message-ID: <198923.rc1010338603@nixpkgs.nixlore.dev>
In-Reply-To: <198923.patch.456fd57a05f6@nixpkgs.nixlore.dev>
References: <198923@nixpkgs.nixlore.dev> <198923.patch.456fd57a05f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198923#discussion_r1010338603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/json-plot/default.nix b/pkgs/applications/graphics/json-plot/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    src = fetchFromGitHub {
> +      inherit owner repo;
> +      rev = version;
> +      hash = "sha256-WWARAh/CF3lGli3VLRzAGaCA8xQyryPi8WcuwvdInjk=";
> +    };
> +
> +    goPackagePath = "github.com/${owner}/${repo}";
> +

No longer required with buildGoModule

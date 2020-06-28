From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batsignal: Init at 1.0.0
Date: Sun, 28 Jun 2020 14:53:33 +0000
Message-ID: <91698.rc446660591@nixpkgs.nixlore.dev>
In-Reply-To: <91698.patch.b7571c9058ae@nixpkgs.nixlore.dev>
References: <91698@nixpkgs.nixlore.dev> <91698.patch.b7571c9058ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91698#discussion_r446660591
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/batsignal/default.nix b/pkgs/applications/misc/batsignal/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "electrickite";
> +    repo = "batsignal";
> +    rev = "${version}";
> +    sha256 = "wy7YhgKfz07u0bp7rWpze+KmSdooOkmU7giaBX3wWkY=";
> +  };
> +
> +  buildInputs = [ libnotify pkg-config glib ];

`pkg-config` should be in `nativeBuildInputs`.

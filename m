From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] russ: init at 0.4.0
Date: Sat, 06 May 2023 21:38:44 +0000
Message-ID: <229808.rc1186749222@nixpkgs.nixlore.dev>
In-Reply-To: <229808.patch.bdb4f7eb373e@nixpkgs.nixlore.dev>
References: <229808@nixpkgs.nixlore.dev> <229808.patch.bdb4f7eb373e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229808#discussion_r1186749222
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/russ/default.nix b/pkgs/applications/networking/feedreaders/russ/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "russ";
> +    rev = "1482bb1df13738fdd4ea1badf2146a9ed8e6656e";
> +    hash = "sha256-MvTMo2q/cQ/LQNdUV8SmHgGlA42kLl0i9mdcoAFV/I4=";
> +  };
> +
> +  cargoHash = "sha256-ObWrwXMGXkLqqM7VXhOXArshk2lVkbOTXhrQImDQp1s=";
> +
> +  nativeBuildInputs = [ xorg.libxcb ];

This is a bit strange of a strange requirement for a non-graphical program, and it built fine for me without it.  What is it used for?

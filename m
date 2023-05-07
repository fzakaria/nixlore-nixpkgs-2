From: "bluskript" <bluskript@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] russ: init at 0.4.0
Date: Sun, 07 May 2023 00:14:34 +0000
Message-ID: <229808.rc1186762028@nixpkgs.nixlore.dev>
In-Reply-To: <229808.rc1186749222@nixpkgs.nixlore.dev>
References: <229808@nixpkgs.nixlore.dev> <229808.rc1186749222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229808#discussion_r1186762028
X-GitHub-Login: bluskript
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

I added it since the README for russ mentioned libxcb deps as a requirement.. it does seem to build fine without it so i'll get rid of this

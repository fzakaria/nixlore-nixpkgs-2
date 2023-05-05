From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] russ: init at 0.4.0
Date: Fri, 05 May 2023 10:07:00 +0000
Message-ID: <229808.rc1185918081@nixpkgs.nixlore.dev>
In-Reply-To: <229808.patch.bdb4f7eb373e@nixpkgs.nixlore.dev>
References: <229808@nixpkgs.nixlore.dev> <229808.patch.bdb4f7eb373e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229808#discussion_r1185918081
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/russ/default.nix b/pkgs/applications/networking/feedreaders/russ/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-MvTMo2q/cQ/LQNdUV8SmHgGlA42kLl0i9mdcoAFV/I4=";
> +  };
> +
> +  cargoHash = "sha256-ObWrwXMGXkLqqM7VXhOXArshk2lVkbOTXhrQImDQp1s=";
> +
> +  nativeBuildInputs = [ xorg.libxcb ];
> +
> +  doCheck = false;

suggestion: leave a comment explaining reasons why tests are disabled

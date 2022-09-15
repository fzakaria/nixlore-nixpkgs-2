From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcmi: init at 1.0.0
Date: Thu, 15 Sep 2022 12:17:19 +0000
Message-ID: <189729.rc971911833@nixpkgs.nixlore.dev>
In-Reply-To: <189729.rc971301226@nixpkgs.nixlore.dev>
References: <189729@nixpkgs.nixlore.dev> <189729.rc971301226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189729#discussion_r971911833
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vcmi/default.nix b/pkgs/games/vcmi/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    qtbase
> +    tbb
> +    zlib
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace Version.cpp.in \
> +      --subst-var-by GIT_SHA1 "${src.rev}";

Thanks, I've added these.

From: "felipeqq2" <felipeqq2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lttoolbox: init at 3.7.1
Date: Wed, 15 Mar 2023 18:07:28 +0000
Message-ID: <203480.rc1137553407@nixpkgs.nixlore.dev>
In-Reply-To: <203480.patch.eee42c636ed3@nixpkgs.nixlore.dev>
References: <203480@nixpkgs.nixlore.dev> <203480.patch.eee42c636ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203480#discussion_r1137553407
X-GitHub-Login: felipeqq2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lttoolbox/default.nix b/pkgs/applications/misc/lttoolbox/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    pkgs.utf8cpp
> +    pkgs.libtool
> +  ];
> +  buildInputs = [
> +    pkgs.libxml2
> +    pkgs.libxml2.dev
> +    pkgs.icu
> +    pkgs.utf8cpp

I suppose this was moved to `nativeBuildInputs`?

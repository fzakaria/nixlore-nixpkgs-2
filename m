From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.ffcv: fix build
Date: Mon, 25 Apr 2022 23:00:16 +0000
Message-ID: <170158.rc858088935@nixpkgs.nixlore.dev>
In-Reply-To: <170158.rc857228282@nixpkgs.nixlore.dev>
References: <170158@nixpkgs.nixlore.dev> <170158.rc857228282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170158#discussion_r858088935
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffcv/default.nix b/pkgs/development/python-modules/ffcv/default.nix
> @@ -5,7 +5,7 @@
>  , numba
>  , opencv4
>  , pandas
> -, pkgconfig
> +, pkg-config

Ahhh gotcha. Good catch!

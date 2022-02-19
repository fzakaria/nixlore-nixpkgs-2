From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Sat, 19 Feb 2022 00:48:57 +0000
Message-ID: <160782.rc810418371@nixpkgs.nixlore.dev>
In-Reply-To: <160782.rc810388568@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev> <160782.rc810388568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#discussion_r810418371
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libyuv/default.nix b/pkgs/development/libraries/libyuv/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://chromium.googlesource.com/libyuv/libyuv.git";
> +    rev = "refs/heads/stable";
> +    sha256 = "sha256-DtRYoaAXb9ZD2OLiKbzKzH5vzuu+Lzu4eHaDgPB9hjU=";
> +  };
> +
> +  patches = [ ./pkg-config.patch ];

Turns out it wasn't really needed afterall. :sweat_smile:

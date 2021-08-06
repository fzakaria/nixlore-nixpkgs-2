From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] fragments: init at 2.0-unstable
Date: Fri, 06 Aug 2021 08:03:47 +0000
Message-ID: <132819.rc684033055@nixpkgs.nixlore.dev>
In-Reply-To: <132819.patch.d8ad340b532b@nixpkgs.nixlore.dev>
References: <132819@nixpkgs.nixlore.dev> <132819.patch.d8ad340b532b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132819#discussion_r684033055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/fragments/default.nix b/pkgs/applications/networking/p2p/fragments/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    autoconf
> +    automake
> +    cmake
> +    desktop-file-utils
> +    libtool
> +    meson
> +    ninja
> +    pkgconfig

You are sure we need all of these?

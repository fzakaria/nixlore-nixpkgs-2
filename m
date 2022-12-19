From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-cts: init at 1.3.4.1
Date: Mon, 19 Dec 2022 18:29:29 +0000
Message-ID: <202854.rc1052509749@nixpkgs.nixlore.dev>
In-Reply-To: <202854.patch.0b7ec912c93e@nixpkgs.nixlore.dev>
References: <202854@nixpkgs.nixlore.dev> <202854.patch.0b7ec912c93e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202854#discussion_r1052509749
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-cts/default.nix b/pkgs/tools/graphics/vulkan-cts/default.nix
> @@ -0,0 +1,143 @@
> [...]
> +  cmakeFlags = [
> +    "-DCMAKE_INSTALL_BINDIR=bin"
> +    "-DCMAKE_INSTALL_LIBDIR=lib"
> +    "-DCMAKE_INSTALL_INCLUDEDIR=include"
> +  ];
> +
> +  postInstall = ''
> +    mv $out $lib

Why?

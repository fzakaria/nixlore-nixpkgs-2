From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kde-gear: 22.08.3 -> 22.12.0
Date: Mon, 12 Dec 2022 07:42:23 +0000
Message-ID: <205149.rc1045487883@nixpkgs.nixlore.dev>
In-Reply-To: <205149.rc1043535723@nixpkgs.nixlore.dev>
References: <205149@nixpkgs.nixlore.dev> <205149.rc1043535723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205149#discussion_r1045487883
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/srcs.nix b/pkgs/applications/kde/srcs.nix
> @@ -4,1867 +4,1875 @@
> [...]
> -      sha256 = "1q668vd237wf7nd5sjygnkbygbj6qwbc9j0l3pgpbd51r220jh04";
> -      name = "cervisia-22.08.3.tar.xz";
> +      url = "${mirror}/stable/release-service/22.12.0/src/cervisia-22.12.0.tar.xz";
> +      sha256 = "16ravvkkj2n4ca0mv44h9bmywls6qmd12y09rbqi612p5baxcm4g";
> +      name = "cervisia-22.12.0.tar.xz";
> +    };
> +  };
> +  colord-kde = {

We already have `colord-kde` in nixpkgs, but as it is now a part of KDE gear, we should drop the "standalone" version and use this instead.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/colord-kde/default.nix

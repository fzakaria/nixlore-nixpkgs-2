From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apitrace: 7.1.old -> 11.1
Date: Sun, 13 Nov 2022 22:03:11 +0000
Message-ID: <201032.rc1020970990@nixpkgs.nixlore.dev>
In-Reply-To: <201032.patch.cb9e4b5e56d5@nixpkgs.nixlore.dev>
References: <201032@nixpkgs.nixlore.dev> <201032.patch.cb9e4b5e56d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201032#discussion_r1020970990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/apitrace/default.nix b/pkgs/applications/graphics/apitrace/default.nix
> @@ -1,27 +1,37 @@
> [...]
> +  python3,
> +  libdwarf,
> +  qtbase,
> +  wrapQtAppsHook,
> +  libglvnd,
> +  gtest,
> +  brotli,
> +}:

Can we please stop using incompatible formatters? Thanks!

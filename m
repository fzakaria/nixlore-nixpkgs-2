From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minify: 2.11.1 -> 2.12.7
Date: Mon, 17 Jul 2023 15:32:52 +0000
Message-ID: <243945.rc1265548986@nixpkgs.nixlore.dev>
In-Reply-To: <243945.rc1265364034@nixpkgs.nixlore.dev>
References: <243945@nixpkgs.nixlore.dev> <243945.rc1265364034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243945#discussion_r1265548986
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/minify/update-go-version-mod.patch b/pkgs/development/web/minify/update-go-version-mod.patch
> @@ -0,0 +1,12 @@
> [...]
> +index cebe363..f9ae9c8 100644
> +--- a/go.mod
> ++++ b/go.mod
> +@@ -1,6 +1,6 @@
> + module github.com/tdewolff/minify/v2
> + 
> +-go 1.13
> ++go 1.18

Done: https://github.com/tdewolff/minify/pull/593

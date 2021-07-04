From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-book: init at 0.0.14.fix
Date: Sun, 04 Jul 2021 02:05:07 +0000
Message-ID: <129176.rc663433310@nixpkgs.nixlore.dev>
In-Reply-To: <129176.rc663428931@nixpkgs.nixlore.dev>
References: <129176@nixpkgs.nixlore.dev> <129176.rc663428931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129176#discussion_r663433310
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/beam-book/default.nix b/pkgs/tools/misc/beam-book/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +let
> +  pname = "the-beam-book";
> +  version = "0.0.14.fix";
> +
> +  bookDirName = "${pname}-${version}";
> +
> +  book = fetchFromGitHub {
> +    name = bookDirName;

I need a name to refer to this source by. When I use `sourceRoot = book`, that fails because that is read-only in the store. How else should I refer to both the main book source and the supplementary file I need to grab?

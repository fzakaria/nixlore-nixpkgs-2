From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klee: build with klee-uclibc
Date: Mon, 21 Feb 2022 00:25:32 +0000
Message-ID: <156413.rc810710036@nixpkgs.nixlore.dev>
In-Reply-To: <156413.patch.98a951c50952@nixpkgs.nixlore.dev>
References: <156413@nixpkgs.nixlore.dev> <156413.patch.98a951c50952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156413#discussion_r810710036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/klee/klee-uclibc.nix b/pkgs/applications/science/logic/klee/klee-uclibc.nix
> @@ -0,0 +1,91 @@
> [...]
> +  version = "1.2";
> +  src = fetchFromGitHub {
> +    owner = "klee";
> +    repo = "klee-uclibc";
> +    rev = "klee_uclibc_v${version}";
> +    sha256 = "qdrGMw+2XwpDsfxdv6swnoaoACcF5a/RWgUxUYbtPrI=";
> +  };
> +  localeSrc = fetchurl {

This should be in the let in.

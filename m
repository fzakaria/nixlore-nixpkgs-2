From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netevent: init at 20201018
Date: Sun, 18 Oct 2020 22:24:55 +0000
Message-ID: <101019.rc507226408@nixpkgs.nixlore.dev>
In-Reply-To: <101019.patch.329c968e50a1@nixpkgs.nixlore.dev>
References: <101019@nixpkgs.nixlore.dev> <101019.patch.329c968e50a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101019#discussion_r507226408
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/netevent/default.nix b/pkgs/tools/inputmethods/netevent/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "netevent";
> +  version = "20201018";
> +
> +  src = fetchFromGitHub {
> +    owner = "Blub";
> +    repo = "netevent";
> +    rev = "ddd330f0dc956a95a111c58ad10546071058e4c1";

It looks like there are some release tags upstream; Debian has some numbered releases as well; can you use one of those instead of an arbitrary hash? Alternatively maybe you want to file an issue upstream asking for a release

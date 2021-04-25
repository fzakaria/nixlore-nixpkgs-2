From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.{h2, hpack}: init at 0.8.0
Date: Sun, 25 Apr 2021 20:30:58 +0000
Message-ID: <120606.rc619873133@nixpkgs.nixlore.dev>
In-Reply-To: <120606.rc619868661@nixpkgs.nixlore.dev>
References: <120606@nixpkgs.nixlore.dev> <120606.rc619868661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120606#discussion_r619873133
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/h2/default.nix b/pkgs/development/ocaml-modules/h2/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +, httpaf
> +, alcotest
> +, yojson
> +, hex
> +}:
> +
> +let
> +  http2-frame-test-case = fetchFromGitHub {

I wanted to use the release tar ball if possible which mainly motivated this. If you don't actually rely on `dune subst` or the likes we can probably use `fetchSubmodules = true`.

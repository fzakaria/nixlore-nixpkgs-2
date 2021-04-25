From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.{h2, hpack}: init at 0.8.0
Date: Sun, 25 Apr 2021 20:01:08 +0000
Message-ID: <120606.rc619868661@nixpkgs.nixlore.dev>
In-Reply-To: <120606.patch.042bf24ee689@nixpkgs.nixlore.dev>
References: <120606@nixpkgs.nixlore.dev> <120606.patch.042bf24ee689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120606#discussion_r619868661
X-GitHub-Login: anmonteiro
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

why prefer this instead of pulling the submodules?

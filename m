From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dura: init at 0.1.0
Date: Fri, 07 Jan 2022 21:38:24 +0000
Message-ID: <153803.rc780543855@nixpkgs.nixlore.dev>
In-Reply-To: <153803.rc780399952@nixpkgs.nixlore.dev>
References: <153803@nixpkgs.nixlore.dev> <153803.rc780399952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153803#discussion_r780543855
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dura/default.nix b/pkgs/development/tools/misc/dura/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "dura";
> +  version = "unstable-2022-01-07";
> +
> +  src = fetchFromGitHub {
> +    owner = "tkellogg";
> +    repo = "dura";
> +    rev = "a41863879772650f2538a978ca926357bae674db";

Here's the complete log: https://gist.github.com/drupol/394fc75a6e8ba5647e6b895608f01eae

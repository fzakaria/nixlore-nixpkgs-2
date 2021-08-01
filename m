From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemon-graph: init at 1.3.1
Date: Sun, 01 Aug 2021 15:56:10 +0000
Message-ID: <131736.rc680530589@nixpkgs.nixlore.dev>
In-Reply-To: <131736.rc678921428@nixpkgs.nixlore.dev>
References: <131736@nixpkgs.nixlore.dev> <131736.rc678921428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131736#discussion_r680530589
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lemon-graph/default.nix b/pkgs/development/libraries/lemon-graph/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    homepage = "https://lemon.cs.elte.hu/trac/lemon";
> +    description = "efficient library for combinatorial optimization tasks on graphs and networks";

Thanks!

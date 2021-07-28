From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemon-graph: init at 1.3.1
Date: Wed, 28 Jul 2021 11:43:35 +0000
Message-ID: <131736.rc678222884@nixpkgs.nixlore.dev>
In-Reply-To: <131736.patch.c925232e679c@nixpkgs.nixlore.dev>
References: <131736@nixpkgs.nixlore.dev> <131736.patch.c925232e679c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131736#discussion_r678222884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lemon-graph/default.nix b/pkgs/development/libraries/lemon-graph/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    homepage = "https://lemon.cs.elte.hu/trac/lemon";
> +    description = "efficient library for combinatorial optimization tasks on graphs and networks";
> +    license = licenses.boost;
> +    maintainers = with maintainers; [ trepetti ];
> +    platforms = platforms.all;

please mark it broken on aarch64.

From: "meatcar" <meatcar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sqlite-utils: depend on sqlite-fts4
Date: Mon, 23 Nov 2020 21:39:54 +0000
Message-ID: <104253.rc529013523@nixpkgs.nixlore.dev>
In-Reply-To: <104253.rc528652789@nixpkgs.nixlore.dev>
References: <104253@nixpkgs.nixlore.dev> <104253.rc528652789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104253#discussion_r529013523
X-GitHub-Login: meatcar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlite-fts4/default.nix b/pkgs/development/python-modules/sqlite-fts4/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Custom Python functions for working with SQLite FTS4";
> +    homepage = "https://github.com/simonw/sqlite-fts4";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.meatcar ];
> +  };
> +

Thanks, change implemented for both packages in the PR.

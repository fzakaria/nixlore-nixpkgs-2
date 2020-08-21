From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rargs: init at 0.3.0
Date: Fri, 21 Aug 2020 17:58:42 +0000
Message-ID: <95509.rc474846089@nixpkgs.nixlore.dev>
In-Reply-To: <95509.patch.03c83e830fb7@nixpkgs.nixlore.dev>
References: <95509@nixpkgs.nixlore.dev> <95509.patch.03c83e830fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95509#discussion_r474846089
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rargs/default.nix b/pkgs/tools/misc/rargs/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  cargoSha256 = "0qzkhx0n28f5wy4fral3adn499q3f10q71cd544s4ghqwqn4khc9";
> +
> +  doCheck=false;  # `rargs`'s test depends on the deprecated `assert_cli` crate, which in turn is not in Nixpkgs
> +
> +  meta = with stdenv.lib; {
> +    description = "xargs + awk with pattern matching support";
> +    homepage    = "https://github.com/lolabout/rargs";
> +    license     = with licenses; [ mit ];

sorry for the PR churn, but do you mind adding yourself as a maintainer?

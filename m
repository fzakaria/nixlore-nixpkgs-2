From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rargs: init at 0.3.0
Date: Mon, 17 Aug 2020 19:13:19 +0000
Message-ID: <95509.rc471720745@nixpkgs.nixlore.dev>
In-Reply-To: <95509.patch.03c83e830fb7@nixpkgs.nixlore.dev>
References: <95509@nixpkgs.nixlore.dev> <95509.patch.03c83e830fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95509#discussion_r471720745
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rargs/default.nix b/pkgs/tools/misc/rargs/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  cargoSha256 = "0qzkhx0n28f5wy4fral3adn499q3f10q71cd544s4ghqwqn4khc9";
> +
> +  doCheck=false;
> +
> +  meta = with stdenv.lib; {
> +    description = "xargs + awk with pattern matching support. `ls *.bak | rargs -p '(.*)\.bak' mv {0} {1}` ";

should be short
```suggestion
    description = "xargs + awk with pattern matching support";
```

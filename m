From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rargs: init at 0.3.0
Date: Wed, 19 Aug 2020 00:55:35 +0000
Message-ID: <95509.rc472573500@nixpkgs.nixlore.dev>
In-Reply-To: <95509.patch.03c83e830fb7@nixpkgs.nixlore.dev>
References: <95509@nixpkgs.nixlore.dev> <95509.patch.03c83e830fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95509#discussion_r472573500
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rargs/default.nix b/pkgs/tools/misc/rargs/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  doCheck=false;
> +
> +  meta = with stdenv.lib; {
> +    description = "xargs + awk with pattern matching support. `ls *.bak | rargs -p '(.*)\.bak' mv {0} {1}` ";
> +    homepage    = "https://github.com/lolabout/rargs";
> +    license     = with licenses; [ mit ];
> +    platforms   = platforms.all;

`buildRustpackage` sets `meta.platforms`.
```suggestion
```

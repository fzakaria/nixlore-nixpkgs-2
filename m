From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pslib: Init at 0.4.6
Date: Fri, 01 Jan 2021 00:02:20 +0000
Message-ID: <107058.rc550708720@nixpkgs.nixlore.dev>
In-Reply-To: <107058.patch.c5c2855647a7@nixpkgs.nixlore.dev>
References: <107058@nixpkgs.nixlore.dev> <107058.patch.c5c2855647a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107058#discussion_r550708720
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pslib/default.nix b/pkgs/development/libraries/pslib/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  done
> +  mkdir -p $dev/include
> +  mv ../include/libps $dev/include
> +  if test -d nix-support; then
> +      mv nix-support $dev
> +  fi
> +  mkdir -p $doc/share/doc/${pname}
> +  cp -r ../doc/. $doc/share/doc/${pname}

can you indent this a bit more? (2 spaces)

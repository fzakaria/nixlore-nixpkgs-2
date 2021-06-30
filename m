From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 30 Jun 2021 04:31:05 +0000
Message-ID: <127736.rc661122269@nixpkgs.nixlore.dev>
In-Reply-To: <127736.rc659186992@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.rc659186992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r661122269
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/builder.sh b/pkgs/stdenv/generic/builder.sh
> @@ -4,18 +4,20 @@ for i in $initialPath; do
>      PATH=$PATH${PATH:+:}$i/bin
>  done
>  
> -mkdir $out
> +mkdir "$out"

I'm happy to remove quotes where you think it's inappropriate. I have a different opinion, but I would like to focus on what we can all agree on. So if you let me know where you think I wrongly added quotes, I'll remove them.

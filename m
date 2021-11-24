From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Rewrite builder in preparation for 0.99
Date: Wed, 24 Nov 2021 07:40:40 +0000
Message-ID: <136921.rc755769191@nixpkgs.nixlore.dev>
In-Reply-To: <136921.rc745483646@nixpkgs.nixlore.dev>
References: <136921@nixpkgs.nixlore.dev> <136921.rc745483646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136921#discussion_r755769191
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/factor98.nix b/pkgs/development/compilers/factor-lang/factor98.nix
> @@ -0,0 +1,178 @@
> [...]
> +    homepage = http://factorcode.org;
> +    license = licenses.bsd2;
> +    description = "A concatenative, stack-based programming language";
> +    maintainers = with maintainers; [ vrthra spacefrogg ];
> +    platforms = lib.intersectLists platforms.x86_64 platforms.linux;
> +  };
> +
> +  passthru = {

Done

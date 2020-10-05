From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logtop: init at 0.7
Date: Mon, 05 Oct 2020 19:39:42 +0000
Message-ID: <99593.rc499828176@nixpkgs.nixlore.dev>
In-Reply-To: <99593.patch.82535188259d@nixpkgs.nixlore.dev>
References: <99593@nixpkgs.nixlore.dev> <99593.patch.82535188259d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99593#discussion_r499828176
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/logtop/default.nix b/pkgs/tools/misc/logtop/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +      logtop displays a real-time count of strings received from stdin.
> +      It can be useful in some cases, like getting the IP flooding your
> +      server or the top buzzing article of your blog
> +    '';
> +    license = licenses.bsd2;
> +    homepage = "https://github.com/JulienPalard/logtop";
> +    platforms = platforms.unix;
> +    maintainers = [ ];

Any reason you don't' want to maintain this?

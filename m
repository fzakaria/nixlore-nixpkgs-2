From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss-plugin-af-readability: init at unstable-2025-10-16
Date: Fri, 03 May 2024 14:03:00 +0000
Message-ID: <257927.rc1589248782@nixpkgs.nixlore.dev>
In-Reply-To: <257927.rc1589070296@nixpkgs.nixlore.dev>
References: <257927@nixpkgs.nixlore.dev> <257927.rc1589070296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257927#discussion_r1589248782
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tt-rss/plugin-readability/default.nix b/pkgs/servers/tt-rss/plugin-readability/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir $out
> +    cp -a * $out/
> +  '';

I don't understand the change, but sure :D

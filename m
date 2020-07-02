From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpromhttp: init at 0.1.1, build in combination with libprom
Date: Thu, 02 Jul 2020 05:15:27 +0000
Message-ID: <91908.rc448753452@nixpkgs.nixlore.dev>
In-Reply-To: <91908.rc448724441@nixpkgs.nixlore.dev>
References: <91908@nixpkgs.nixlore.dev> <91908.rc448724441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91908#discussion_r448753452
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/prometheus-client-c/default.nix b/pkgs/development/libraries/prometheus-client-c/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +        repo = "prometheus-client-c";
> +        rev = "v${version}";
> +        sha256 = "0g69s24xwrv5974acshrhnp6i8rpby8c6bhz15m3d8kpgjw3cm8f";
> +      };
> +
> +      nativeBuildInputs = [ cmake ];
> +      inherit buildInputs;
> +      doCheck = false;

Thanks!

FWIW, I much prefer local squashing in a monorepo like this -- some committers make merge commits instead of squashing, which leads to those fixup commits ending up in the history which (IMO) looks ugly.

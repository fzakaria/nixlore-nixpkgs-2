From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] trafficserver: init at 9.0.0
Date: Sun, 21 Mar 2021 04:08:35 +0000
Message-ID: <114116.rc598217396@nixpkgs.nixlore.dev>
In-Reply-To: <114116.patch.4b5941de625e@nixpkgs.nixlore.dev>
References: <114116@nixpkgs.nixlore.dev> <114116.patch.4b5941de625e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114116#discussion_r598217396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/trafficserver/default.nix b/pkgs/servers/trafficserver/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    perl
> +    openssl.dev
> +    pcre.dev
> +    zlib.dev

Those belong into buildInputs and autoconf should pick them up then.

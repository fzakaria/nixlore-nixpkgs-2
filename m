From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deckmaster: init at 0.8.0
Date: Fri, 05 Aug 2022 08:09:12 +0000
Message-ID: <184905.rc938560823@nixpkgs.nixlore.dev>
In-Reply-To: <184905.rc938540524@nixpkgs.nixlore.dev>
References: <184905@nixpkgs.nixlore.dev> <184905.rc938540524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184905#discussion_r938560823
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/deckmaster/default.nix b/pkgs/applications/misc/deckmaster/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  proxyVendor = true;
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [
> +    roboto

Wow, you learn something every day, didn't realise usage in wrapper would ensure a package was made available at run time!

Thanks @SuperSandro2000, I've removed the redundant `buildInputs`, built, tested, and force pushed.

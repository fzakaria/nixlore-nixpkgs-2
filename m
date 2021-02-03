From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agate: init at 2.3.0
Date: Wed, 03 Feb 2021 20:40:05 +0000
Message-ID: <111791.rc569732717@nixpkgs.nixlore.dev>
In-Reply-To: <111791.patch.cc0e52acebd7@nixpkgs.nixlore.dev>
References: <111791@nixpkgs.nixlore.dev> <111791.patch.cc0e52acebd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111791#discussion_r569732717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gemini/agate/default.nix b/pkgs/servers/gemini/agate/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "sha256-rwoEZnxh0x+xaggJuoeSjE1ctF43ChW5awcDJyoWioA=";
> +  };
> +
> +  cargoSha256 = "sha256-ey/fUHkPoWjWlLjh1WNpwMKOkdQKgFYcLwQdx2RQ3CI=";
> +
> +  meta = with lib; {
> +    homepage = "gemini://gem.limpet.net/agate";
> +    changelog = "gemini://gem.limpet.net/agate";

```suggestion
    homepage = "https://proxy.vulpes.one/gemini/gem.limpet.net/agate";
    changelog = "https://proxy.vulpes.one/gemini/gem.limpet.net/agate";
```

It is just nicer when people don't need to fiddle with some protocol to know what it is. The gopher link should be converted, too.

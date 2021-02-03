From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agate: init at 2.3.0
Date: Wed, 03 Feb 2021 20:56:37 +0000
Message-ID: <111791.rc569742241@nixpkgs.nixlore.dev>
In-Reply-To: <111791.rc569732717@nixpkgs.nixlore.dev>
References: <111791@nixpkgs.nixlore.dev> <111791.rc569732717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111791#discussion_r569742241
X-GitHub-Login: 06kellyjac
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

I guess I can put the github but for some reason theres no changelog on there
But since this is a gemini server I'd expect the person to be happy using that protocol.

Same with the gopher one, its specifically a gopher terminal browser

---

Edit: just saw the change actually and https://proxy.vulpes.one/ proxy links look good

Ill look at changing the gopher one tomorrow

From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: init at 2.9.11
Date: Mon, 21 Aug 2023 09:33:59 +0000
Message-ID: <242057.rc1299864940@nixpkgs.nixlore.dev>
In-Reply-To: <242057@nixpkgs.nixlore.dev>
References: <242057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242057#discussion_r1299864940
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/stats/default.nix b/pkgs/tools/system/stats/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "stats";
> +  version = "2.9.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/exelban/stats/releases/download/v${finalAttrs.version}/Stats.dmg";
> +    sha256 = "0cnzxv6p9v8pdpgyaihmpassqvdzabbf0hfbq8v8j3pn1k7msjc5";

Would you please use SRI hash?

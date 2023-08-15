From: "tiredofit" <tiredofit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crypto-tracker: init at 0.1.8
Date: Tue, 15 Aug 2023 22:53:25 +0000
Message-ID: <247806.rc1295220647@nixpkgs.nixlore.dev>
In-Reply-To: <247806.rc1290934610@nixpkgs.nixlore.dev>
References: <247806@nixpkgs.nixlore.dev> <247806.rc1290934610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247806#discussion_r1295220647
X-GitHub-Login: tiredofit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/crypto-tracker/default.nix b/pkgs/tools/misc/crypto-tracker/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  vendorHash = "sha256-ORdDrZ61u76mz2oZyxfdf7iuo9SnuQeDxESt9lORhgQ=";
> +
> +  meta = with lib; {
> +    description = "Program to retrieve the latest price for several cryptocurrencies using the CoinMarketCap API";
> +    homepage = "https://github.com/Nox04/crypto-tracker";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ tiredofit ];
> +    platforms = platforms.all;

OK, did not know that, I committed the suggestion.

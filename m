From: "tiredofit" <tiredofit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crypto-tracker: init at 0.1.8
Date: Tue, 08 Aug 2023 14:54:19 +0000
Message-ID: <247806.rc1287246223@nixpkgs.nixlore.dev>
In-Reply-To: <247806.rc1286742879@nixpkgs.nixlore.dev>
References: <247806@nixpkgs.nixlore.dev> <247806.rc1286742879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247806#discussion_r1287246223
X-GitHub-Login: tiredofit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/crypto-tracker/default.nix b/pkgs/tools/misc/crypto-tracker/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256-ORdDrZ61u76mz2oZyxfdf7iuo9SnuQeDxESt9lORhgQ=";
> +
> +  meta = with lib; {
> +    description = "This is a simple script written in Go to retrieve the latest price for several cryptocurrencies using the CoinMarketCap API";
> +    homepage = "https://github.com/Nox04/crypto-tracker";
> +    license = licenses.publicDomain;

Thanks for check! I didn't see it in the source repo. Will now know for next time.

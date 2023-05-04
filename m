From: "icyrockcom" <icyrockcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.finvizfinance: init at 0.14.5
Date: Thu, 04 May 2023 17:08:33 +0000
Message-ID: <215395.rc1185288202@nixpkgs.nixlore.dev>
In-Reply-To: <215395.rc1185110075@nixpkgs.nixlore.dev>
References: <215395@nixpkgs.nixlore.dev> <215395.rc1185110075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215395#discussion_r1185288202
X-GitHub-Login: icyrockcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/finvizfinance/default.nix b/pkgs/development/python-modules/finvizfinance/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  '';
> +
> +  propagatedBuildInputs = [
> +    beautifulsoup4
> +    datetime
> +    lxml
> +    pandas
> +    pytest

Thanks, I've updated that - many tests require network access, so I've disabled a bunch. Let me know if that looks good.

From: "icyrockcom" <icyrockcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.finvizfinance: init at 0.14.5
Date: Thu, 04 May 2023 17:08:50 +0000
Message-ID: <215395.rc1185288477@nixpkgs.nixlore.dev>
In-Reply-To: <215395.rc1185119664@nixpkgs.nixlore.dev>
References: <215395@nixpkgs.nixlore.dev> <215395.rc1185119664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215395#discussion_r1185288477
X-GitHub-Login: icyrockcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/finvizfinance/default.nix b/pkgs/development/python-modules/finvizfinance/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "finvizfinance"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Finviz Finance information downloader";
> +    homepage = "https://github.com/lit26/finvizfinance";

Apologizes, I've missed this - updated now. Let me know how it looks.

From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ghz: init at 0.109.0
Date: Fri, 29 Jul 2022 08:21:50 +0000
Message-ID: <183514.rc932990271@nixpkgs.nixlore.dev>
In-Reply-To: <183514.patch.17aacedbbe87@nixpkgs.nixlore.dev>
References: <183514@nixpkgs.nixlore.dev> <183514.patch.17aacedbbe87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183514#discussion_r932990271
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ghz/default.nix b/pkgs/tools/networking/ghz/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "sha256-5l2PeN+VxTaORAkmAfI9TCGd4W6y8BFs/eY4T9nYJuc=";
> +  };
> +  proxyVendor = true;
> +  vendorSha256 = "sha256-R1OB4jTmyyS2O91vqSNjmSA19KutHzPLcLQ7R7tCsIA=";
> +
> +  subPackages = ["cmd/ghz" "cmd/ghz-web"];
> +
> +  meta = {

```suggestion
  meta = with lib; {
```
Please also remove other occurrences of `lib`.

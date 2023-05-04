From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.finvizfinance: init at 0.14.5
Date: Thu, 04 May 2023 14:33:30 +0000
Message-ID: <215395.rc1185110075@nixpkgs.nixlore.dev>
In-Reply-To: <215395.patch.476713fc6671@nixpkgs.nixlore.dev>
References: <215395@nixpkgs.nixlore.dev> <215395.patch.476713fc6671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215395#discussion_r1185110075
X-GitHub-Login: natsukium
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

```suggestion
```
We need to use `pytestCheckHook`.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook-using-pytestcheckhook

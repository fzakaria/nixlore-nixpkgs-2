From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.dns-lexicon: init at 3.14.1 and add aviallon to maintainers
Date: Sat, 16 Sep 2023 00:17:42 +0000
Message-ID: <255084.rc1327874273@nixpkgs.nixlore.dev>
In-Reply-To: <255084.patch.a6d734cd8a2b@nixpkgs.nixlore.dev>
References: <255084@nixpkgs.nixlore.dev> <255084.patch.a6d734cd8a2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255084#discussion_r1327874273
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dns-lexicon/default.nix b/pkgs/development/python-modules/dns-lexicon/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-+h1xt5vH49BWsKqxoRFg1X18Uk6qUPQwNVLWr/L/5RQ=";
> +  };
> +
> +  meta = with lib; {
> +    description = "Manipulate DNS records on various DNS providers in a standardized way.";
> +    homepage = "https://github.com/AnalogJ/lexicon";

```suggestion
    homepage = "https://github.com/AnalogJ/lexicon";
    changelog = "https://github.com/AnalogJ/lexicon/blob/v${version]/CHANGELOG.md";
```
Would you please add meta.changelog for future updates?

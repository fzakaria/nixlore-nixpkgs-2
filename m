From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.cmarkgfm: 0.5.2 -> 0.5.3
Date: Sun, 21 Mar 2021 23:42:38 +0000
Message-ID: <116308.rc598358000@nixpkgs.nixlore.dev>
In-Reply-To: <116308.patch.92a955754d19@nixpkgs.nixlore.dev>
References: <116308@nixpkgs.nixlore.dev> <116308.patch.92a955754d19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116308#discussion_r598358000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/semver/default.nix b/pkgs/development/python-modules/semver/default.nix
> @@ -7,21 +7,23 @@
> [...]
>      owner = "python-semver";
>      repo = "python-semver";
>      rev = version;
> -    sha256 = "0yxjmcgk5iwp53l9z1cg0ajrj18i09ircs11ifpdrggzm8n1blf3";
> +    sha256 = "sha256-IWTo/P9JRxBQlhtcH3JMJZZrwAA8EALF4dtHajWUc4w=";
>    };
>  
>    preCheck = "rm -rf dist"; # confuses source vs dist imports in pytest

```suggestion
  preCheck = "rm -r dist"; # confuses source vs dist imports in pytest
```

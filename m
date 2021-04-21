From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 00:04:24 +0000
Message-ID: <120009.rc617111709@nixpkgs.nixlore.dev>
In-Reply-To: <120009.patch.5b7ba25dc918@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.patch.5b7ba25dc918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617111709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urlpy/default.nix b/pkgs/development/python-modules/urlpy/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    publicsuffix2
> +  ];
> +
> +  meta = with lib; {
> +    description = "Simple URL parsing, canonicalization and equivalence";
> +    homepage = "http://github.com/nexB/urlpy";

```suggestion
    homepage = "https://github.com/nexB/urlpy";
```

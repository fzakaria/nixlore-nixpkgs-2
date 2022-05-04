From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{nbclient: 0.5.11 -> 0.6.2, nbconvert: 6.4.2 -> 6.5.0, bleach: 4.1.0 -> 5.0.0}
Date: Wed, 04 May 2022 17:30:17 +0000
Message-ID: <168473.rc865097055@nixpkgs.nixlore.dev>
In-Reply-To: <168473.patch.5f8ac4de773c@nixpkgs.nixlore.dev>
References: <168473@nixpkgs.nixlore.dev> <168473.patch.5f8ac4de773c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168473#discussion_r865097055
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
> @@ -20,15 +18,17 @@
> [...]
>    pname = "nbconvert";
> -  version = "6.4.5";
> +  version = "6.5.0";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "sha256-IRY6jiBzwHEJyo85iDbkXv26KqzqaNb3WopUX+8HDU4=";
> +    sha256 = "sha256-Ij5G4nq+hZa4rtVDAfrbukM7f/6oGWpo/Xsf9Qnu6Z0=";

```suggestion
    hash = "sha256-Ij5G4nq+hZa4rtVDAfrbukM7f/6oGWpo/Xsf9Qnu6Z0=";
```

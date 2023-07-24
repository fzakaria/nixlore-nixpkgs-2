From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.trafilatura: init at 1.6.3
Date: Mon, 24 Jul 2023 15:52:10 +0000
Message-ID: <244656.rc1272452916@nixpkgs.nixlore.dev>
In-Reply-To: <244656.patch.5731572c47b9@nixpkgs.nixlore.dev>
References: <244656@nixpkgs.nixlore.dev> <244656.patch.5731572c47b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244656#discussion_r1272452916
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/courlan/default.nix b/pkgs/development/python-modules/courlan/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "0.9.3";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-fm3Sp+V4U7lNuWVu4XabjNrMu0mCNGiRxCM4Mp1+CVg=";

For SRi hashes please use `hash`. 

```suggestion
    hash = "sha256-fm3Sp+V4U7lNuWVu4XabjNrMu0mCNGiRxCM4Mp1+CVg=";
```

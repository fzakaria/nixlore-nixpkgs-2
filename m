From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.sphinxcontrib-openapi: unbreak, switch to cilium fork
Date: Thu, 25 Aug 2022 18:33:48 +0000
Message-ID: <188280.rc955295758@nixpkgs.nixlore.dev>
In-Reply-To: <188280.patch.4c9c4cf95ae1@nixpkgs.nixlore.dev>
References: <188280@nixpkgs.nixlore.dev> <188280.patch.4c9c4cf95ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188280#discussion_r955295758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix b/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
> @@ -1,26 +1,55 @@
> [...]
>  
> +  patches = [
> +    (
> +      fetchpatch {
> +        url = "https://github.com/cilium/openapi/pull/1/commits/184a41c90129397c07b1f69bd1a51ea3b94422d3.patch";
> +        hash = "sha256-SRhj6D6TKX6gW4mLMW+Bx85YjDFaKElDd9HKlPmfqq8=";
> +      }
> +    )

```suggestion
    (fetchpatch {
      url = "https://github.com/cilium/openapi/pull/1/commits/184a41c90129397c07b1f69bd1a51ea3b94422d3.patch";
      hash = "sha256-SRhj6D6TKX6gW4mLMW+Bx85YjDFaKElDd9HKlPmfqq8=";
    })
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.molecule{,-docker}: init
Date: Mon, 11 Oct 2021 13:04:27 +0000
Message-ID: <138849.rc726099245@nixpkgs.nixlore.dev>
In-Reply-To: <138849.patch.07a666040bf0@nixpkgs.nixlore.dev>
References: <138849@nixpkgs.nixlore.dev> <138849.patch.07a666040bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138849#discussion_r726099245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/molecule/default.nix b/pkgs/development/python-modules/molecule/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1jp0djj69w0vw2697yr471zdkvd4smggcfvan5z8v6f0wncz0an8";
> +  };
> +
> +  postPatch = ''
> +    # loosen dependency constraints

```suggestion
```
That comment does not add any additional information, you can see that below.

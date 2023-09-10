From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cantools: init at 38.0.2
Date: Sun, 10 Sep 2023 22:56:38 +0000
Message-ID: <232392.rc1320879000@nixpkgs.nixlore.dev>
In-Reply-To: <232392.patch.52de239082e5@nixpkgs.nixlore.dev>
References: <232392@nixpkgs.nixlore.dev> <232392.patch.52de239082e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232392#discussion_r1320879000
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cantools/default.nix b/pkgs/development/python-modules/cantools/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  propagatedBuildInputs = [
> +    argparse-addons
> +    bitstruct
> +    can
> +    crccheck
> +    diskcache
> +    matplotlib
> +    parameterized

Please move to native check inputs

```suggestion
```

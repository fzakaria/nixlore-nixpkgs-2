From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sourmash: init at 4.8.3
Date: Fri, 18 Aug 2023 02:46:30 +0000
Message-ID: <230596.rc1297929310@nixpkgs.nixlore.dev>
In-Reply-To: <230596.patch.e17a9b76d749@nixpkgs.nixlore.dev>
References: <230596@nixpkgs.nixlore.dev> <230596.patch.e17a9b76d749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230596#discussion_r1297929310
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sourmash/default.nix b/pkgs/development/python-modules/sourmash/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  pname = "sourmash";
> +  version = "4.8.3";
> +  format = "pyproject";
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-LIMpL9cLafytRFyPam/FBNi757j1v6o1FG/K2JknDQY=";

```suggestion
    hash = "sha256-LIMpL9cLafytRFyPam/FBNi757j1v6o1FG/K2JknDQY=";
```

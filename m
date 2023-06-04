From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Sun, 04 Jun 2023 01:16:06 +0000
Message-ID: <167249.rc1216019268@nixpkgs.nixlore.dev>
In-Reply-To: <167249.patch.1a6070c96849@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.patch.1a6070c96849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r1216019268
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/whoogle-search/default.nix b/pkgs/applications/networking/whoogle-search/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  src = python3.pkgs.fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-r/DrI1xugKU3pxTA/5h2Oo9ubyVngZSVQmswbqOq3uQ=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    setuptools
> +

```suggestion
```

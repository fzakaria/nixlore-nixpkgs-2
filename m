From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.umap-learn: 0.4.5 -> 0.5.0 (fix the build)
Date: Sun, 24 Jan 2021 13:19:30 +0000
Message-ID: <110688.rc563291643@nixpkgs.nixlore.dev>
In-Reply-To: <110688.patch.3012c1c88442@nixpkgs.nixlore.dev>
References: <110688@nixpkgs.nixlore.dev> <110688.patch.3012c1c88442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110688#discussion_r563291643
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynndescent/default.nix b/pkgs/development/python-modules/pynndescent/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "74a05a54d13573a38878781d44812ac6df97d8762a56f9bb5dd87a99911820fe";
> +  };
> +
> +  patches = [
> +    # fixes tests, included in next version

```suggestion
    # fixes tests, included in 0.5.2
```

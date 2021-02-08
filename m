From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libpurecool: init at 0.6.4
Date: Mon, 08 Feb 2021 15:18:18 +0000
Message-ID: <112403.rc572128711@nixpkgs.nixlore.dev>
In-Reply-To: <112403.patch.0a9719675a78@nixpkgs.nixlore.dev>
References: <112403@nixpkgs.nixlore.dev> <112403.patch.0a9719675a78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112403#discussion_r572128711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libpurecool/default.nix b/pkgs/development/python-modules/libpurecool/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1kwbinbg0i4fca1bpx6jwa1fiw71vg0xa89jhq4pmnl5cn9c8kqx";
> +  };
> +
> +  # Remove vendorized zeroconf, https://github.com/etheralm/libpurecool/issues/33
> +  postPatch = ''
> +    rm -rf libpurecool/zeroconf.py

```suggestion
    rm libpurecool/zeroconf.py
```

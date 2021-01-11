From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pypykatz: init at 0.3.15
Date: Mon, 11 Jan 2021 08:07:49 +0000
Message-ID: <109005.rc554870229@nixpkgs.nixlore.dev>
In-Reply-To: <109005.patch.4a286edf6b79@nixpkgs.nixlore.dev>
References: <109005@nixpkgs.nixlore.dev> <109005.patch.4a286edf6b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109005#discussion_r554870229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msldap/default.nix b/pkgs/development/python-modules/msldap/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "msldap";
> +  version = "0.3.22";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1ivq56953skql8f255nqx2sg4mm0kz2pr5b4dx62dx7jdgd1xym3";
> +  };
> +  propagatedBuildInputs = [

```suggestion
  };

  propagatedBuildInputs = [
```

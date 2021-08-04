From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.subprocess-tee: init at 0.3.2
Date: Wed, 04 Aug 2021 13:29:35 +0000
Message-ID: <130576.rc682616611@nixpkgs.nixlore.dev>
In-Reply-To: <130576.patch.e46127fb1c9d@nixpkgs.nixlore.dev>
References: <130576@nixpkgs.nixlore.dev> <130576.patch.e46127fb1c9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130576#discussion_r682616611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/subprocess-tee/default.nix b/pkgs/development/python-modules/subprocess-tee/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "0.3.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "01b0z8mcm568v9carhi0py1hs34wrbnlzyvdmhqzipql407kdpk2";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  nativeBuildInputs = [
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] parsedmarc: Add package and NixOS module
Date: Sat, 05 Jun 2021 19:38:43 +0000
Message-ID: <125404.rc646027992@nixpkgs.nixlore.dev>
In-Reply-To: <125404.patch.d46e78fd76f9@nixpkgs.nixlore.dev>
References: <125404@nixpkgs.nixlore.dev> <125404.patch.d46e78fd76f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125404#discussion_r646027992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  disabled = !isPy3k;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0prfd76rv4a8rbfk755lzmpdbq47dhmc14i3aj4alhmpx0c0kaqz";
> +  };
> +
> +  propagatedBuildInputs = with pythonPackages; [

```suggestion
  propagatedBuildInputs = [
```

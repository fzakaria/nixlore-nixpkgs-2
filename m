From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.stanza: init 1.3.0
Date: Fri, 29 Oct 2021 16:20:22 +0000
Message-ID: <143679.rc739375974@nixpkgs.nixlore.dev>
In-Reply-To: <143679.patch.aa6463cae654@nixpkgs.nixlore.dev>
References: <143679@nixpkgs.nixlore.dev> <143679.patch.aa6463cae654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143679#discussion_r739375974
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stanza/default.nix b/pkgs/development/python-modules/stanza/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "1wqhz82p158vhch3z3vglgy0s8qwr2aj83dm6y5qgkpbximc3l3h";
> +  };
> +
> +  disabled = pythonOlder "3.6";
> +
> +  propagatedBuildInputs = with python3Packages; [

```suggestion
  propagatedBuildInputs = [
```

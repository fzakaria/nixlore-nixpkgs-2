From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.xxh: init as 0.8.7
Date: Mon, 20 Dec 2021 08:36:53 +0000
Message-ID: <151112.rc772169425@nixpkgs.nixlore.dev>
In-Reply-To: <151112.patch.c68aa0e962c8@nixpkgs.nixlore.dev>
References: <151112@nixpkgs.nixlore.dev> <151112.patch.c68aa0e962c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151112#discussion_r772169425
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/xxh/default.nix b/pkgs/shells/xxh/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +buildPythonApplication rec {
> +  pname = "xxh-xxh";
> +  version = "0.8.7";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-NggUTiA1t9Oookhzs9106htEYIkpceJlUG/UYnStKXM=";
> +  };
> +  propagatedBuildInputs = with python3Packages; [

```suggestion
  };

  propagatedBuildInputs = with python3Packages; [
```

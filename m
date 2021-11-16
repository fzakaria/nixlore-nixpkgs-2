From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.allure-pytest: init at 2.9.45
Date: Tue, 16 Nov 2021 09:23:48 +0000
Message-ID: <142396.rc750070268@nixpkgs.nixlore.dev>
In-Reply-To: <142396.patch.449564ccce5a@nixpkgs.nixlore.dev>
References: <142396@nixpkgs.nixlore.dev> <142396.patch.449564ccce5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142396#discussion_r750070268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/allure-python-commons-test/default.nix b/pkgs/development/python-modules/allure-python-commons-test/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  disabled = pythonOlder "3.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0rn8ccxxrm27skv3avdiw56zc4fk2h7nrk3jamqmx6fnvmshiz5f";
> +  };
> +
> +  buildInputs = [

```suggestion
  nativeBuildInputs = [
```

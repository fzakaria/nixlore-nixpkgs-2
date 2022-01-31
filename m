From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ete3: init at 3.1.2
Date: Mon, 31 Jan 2022 19:53:20 +0000
Message-ID: <150972.rc796014012@nixpkgs.nixlore.dev>
In-Reply-To: <150972.patch.1d1dc0303895@nixpkgs.nixlore.dev>
References: <150972@nixpkgs.nixlore.dev> <150972.patch.1d1dc0303895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150972#discussion_r796014012
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ete3/default.nix b/pkgs/development/python-modules/ete3/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, pyqt4
> +, pyqt5
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ete3";
> +  version = "3.1.2";
> +  src = fetchPypi {

```suggestion
  version = "3.1.2";
  
  src = fetchPypi {
```

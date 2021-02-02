From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cmsis-svd: init at 0.4
Date: Tue, 02 Feb 2021 12:37:37 +0000
Message-ID: <111638.rc568568313@nixpkgs.nixlore.dev>
In-Reply-To: <111638.patch.ab2f1e78cd7a@nixpkgs.nixlore.dev>
References: <111638@nixpkgs.nixlore.dev> <111638.patch.ab2f1e78cd7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111638#discussion_r568568313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmsis-svd/default.nix b/pkgs/development/python-modules/cmsis-svd/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "cmsis-svd";
> +  version = "0.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "posborne";
> +    repo = "${pname}";

```suggestion
    repo = pname;
```

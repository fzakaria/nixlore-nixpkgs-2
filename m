From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add albumentations, qudida, grad-cam, and ttach
Date: Sat, 03 Sep 2022 20:22:58 +0000
Message-ID: <165715.rc962198416@nixpkgs.nixlore.dev>
In-Reply-To: <165715.patch.0a59b1591ec8@nixpkgs.nixlore.dev>
References: <165715@nixpkgs.nixlore.dev> <165715.patch.0a59b1591ec8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165715#discussion_r962198416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grad-cam/default.nix b/pkgs/development/python-modules/grad-cam/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, tqdm
> +, opencv3
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "grad-cam";
> +  version = "1.3.7";
> +  src = fetchPypi {

```suggestion
  version = "1.3.7";

  src = fetchPypi {
```

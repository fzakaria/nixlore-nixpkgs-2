From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-multicodec: init at 0.2.1
Date: Tue, 09 Feb 2021 14:04:07 +0000
Message-ID: <112518.rc572908838@nixpkgs.nixlore.dev>
In-Reply-To: <112518.patch.a4cca84b0aeb@nixpkgs.nixlore.dev>
References: <112518@nixpkgs.nixlore.dev> <112518.patch.a4cca84b0aeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112518#discussion_r572908838
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-multicodec/default.nix b/pkgs/development/python-modules/py-multicodec/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "multicodec" ];
> +
> +  meta = with pkgs.lib; {

```suggestion
  meta = with lib; {
```

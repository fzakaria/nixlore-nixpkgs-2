From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] controku: init at 1.1.0
Date: Wed, 27 Sep 2023 12:50:44 +0000
Message-ID: <256009.rc1338558715@nixpkgs.nixlore.dev>
In-Reply-To: <256009.patch.704910aa640a@nixpkgs.nixlore.dev>
References: <256009@nixpkgs.nixlore.dev> <256009.patch.704910aa640a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256009#discussion_r1338558715
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ssdpy/default.nix b/pkgs/development/python-modules/ssdpy/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-mock
> +  ];
> +
> +  pythonImportsCheck = [ "ssdpy" ];
> +
> +  disabledTests = [

```suggestion
  disabledTests = [
    # They all require network access
```

From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.git-url-parse: init at 1.2.2
Date: Thu, 10 Aug 2023 14:55:30 +0000
Message-ID: <244734.rc1290265196@nixpkgs.nixlore.dev>
In-Reply-To: <244734.patch.e25035446533@nixpkgs.nixlore.dev>
References: <244734@nixpkgs.nixlore.dev> <244734.patch.e25035446533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244734#discussion_r1290265196
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-url-parse/default.nix b/pkgs/development/python-modules/git-url-parse/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  propagatedBuildInputs = [
> +    pbr
> +  ];
> +
> +  pythonImportsCheck = [ "giturlparse" ];
> +
> +  nativeCheckInputs = [
> +    pytest

```suggestion
    pytestCheckHook
```
Would you please use `pytestCheckHook`?

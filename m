From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pricehist: init at 1.4.6
Date: Wed, 06 Sep 2023 15:29:41 +0000
Message-ID: <253302.rc1317472494@nixpkgs.nixlore.dev>
In-Reply-To: <253302.patch.39a37b7705a1@nixpkgs.nixlore.dev>
References: <253302@nixpkgs.nixlore.dev> <253302.patch.39a37b7705a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253302#discussion_r1317472494
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pricehist/default.nix b/pkgs/tools/misc/pricehist/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  propagatedBuildInputs = [
> +    requests
> +    lxml
> +    cssselect
> +    curlify
> +    poetry-core
> +  ];
> +

```suggestion

  nativeCheckInputs = [
    responses
    pytest-mock
    pytestCheckHook
  ];
```

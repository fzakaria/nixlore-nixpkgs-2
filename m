From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] changedetection-io: init at 0.39.20.4
Date: Tue, 18 Oct 2022 05:41:29 +0000
Message-ID: <196488.rc997739386@nixpkgs.nixlore.dev>
In-Reply-To: <196488.patch.5d80a5129d31@nixpkgs.nixlore.dev>
References: <196488@nixpkgs.nixlore.dev> <196488.patch.5d80a5129d31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196488#discussion_r997739386
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,216 @@
> [...]
> +  propagatedBuildInputs = [
> +    greenlet
> +    pyee
> +  ];
> +
> +  postPatch = ''
> +    # substituteInPlace meta.yaml \
> +    #   --replace "pyee ==8.1.0" "pyee"

```suggestion
```
Given we don't use Conda, this can probably go

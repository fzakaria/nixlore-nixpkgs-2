From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytm: init at 1.2.0
Date: Mon, 25 Oct 2021 12:33:48 +0000
Message-ID: <142609.rc735553136@nixpkgs.nixlore.dev>
In-Reply-To: <142609.patch.9d03ddeca9a4@nixpkgs.nixlore.dev>
References: <142609@nixpkgs.nixlore.dev> <142609.patch.9d03ddeca9a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142609#discussion_r735553136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytm/default.nix b/pkgs/development/python-modules/pytm/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +      pname = "pydal";
> +      version = "20200714.1";
> +      sha256 = "0br4s5r52bd5hc3g692rz36vvsfj0w3s8wpsgv79q289n3nbhdfx";
> +    };
> +
> +    postPatch = ''
> +    # we can ignore test issues with the password strength checker when building for pytm
> +    sed -i 's/rtn = IS_STRONG.es=True.."Abcd1234"./return/' tests/validators.py

```suggestion
      # we can ignore test issues with the password strength checker when building for pytm
      sed -i 's/rtn = IS_STRONG.es=True.."Abcd1234"./return/' tests/validators.py
```

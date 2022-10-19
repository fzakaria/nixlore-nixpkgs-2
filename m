From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvitop: init at 0.10.0
Date: Wed, 19 Oct 2022 14:12:53 +0000
Message-ID: <196733.rc999517032@nixpkgs.nixlore.dev>
In-Reply-To: <196733.patch.687253e0b06b@nixpkgs.nixlore.dev>
References: <196733@nixpkgs.nixlore.dev> <196733.patch.687253e0b06b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196733#discussion_r999517032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvitop/default.nix b/pkgs/tools/system/nvitop/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [
> +    cachetools
> +    psutil
> +    termcolor
> +    nvidia-ml-py
> +  ];
> +
> +  doCheck = false;

```suggestion
  # has no tests
  doCheck = false;
```

and missing pythonImportsCheck if that works.

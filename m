From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.qiskit: 0.19.6 -> 0.20.0 & update components
Date: Mon, 17 Aug 2020 20:08:34 +0000
Message-ID: <95713.rc471747111@nixpkgs.nixlore.dev>
In-Reply-To: <95713.patch.83c19967b5f2@nixpkgs.nixlore.dev>
References: <95713@nixpkgs.nixlore.dev> <95713.patch.83c19967b5f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95713#discussion_r471747111
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yfinance/default.nix b/pkgs/development/python-modules/yfinance/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    multitasking
> +    numpy
> +    pandas
> +    requests
> +  ];
> +
> +  doCheck = false;  # Tests require internet access
> +  pythonImportsCheck = ["yfinance"];

```suggestion
  pythonImportsCheck = [ "yfinance" ];
```

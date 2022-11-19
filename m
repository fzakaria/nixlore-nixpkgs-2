From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] austin, austin-python, austin-tui: init
Date: Sat, 19 Nov 2022 05:41:33 +0000
Message-ID: <198825.rc1027039154@nixpkgs.nixlore.dev>
In-Reply-To: <198825.patch.d8c6b21d9100@nixpkgs.nixlore.dev>
References: <198825@nixpkgs.nixlore.dev> <198825.patch.d8c6b21d9100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198825#discussion_r1027039154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/austin/default.nix b/pkgs/development/tools/profiling/austin/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    libbfd
> +    libiberty
> +    libunwind
> +    zlib
> +  ];
> +
> +  checkInputs = with python3Packages; [
> +    (austin-python.override { austin = null; })

```suggestion
    austin-python
```

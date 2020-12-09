From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vncdo: 0.11.2 -> 0.12.0
Date: Wed, 09 Dec 2020 01:28:32 +0000
Message-ID: <106380.rc538934929@nixpkgs.nixlore.dev>
In-Reply-To: <106380.patch.2d086a1002fe@nixpkgs.nixlore.dev>
References: <106380@nixpkgs.nixlore.dev> <106380.patch.2d086a1002fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106380#discussion_r538934929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/vncdo/default.nix b/pkgs/tools/admin/vncdo/default.nix
> @@ -1,26 +1,26 @@
> [...]
>      twisted
>      pexpect
>      nose
>      ptyprocess
>    ];
>  
> -  doCheck = false;
> +  doCheck = !isPy27;

```suggestion
  doCheck = true;
```

python3Packages are not available under Python 2.7

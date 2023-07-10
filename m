From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Mon, 10 Jul 2023 00:27:40 +0000
Message-ID: <238378.rc1257585551@nixpkgs.nixlore.dev>
In-Reply-To: <238378.patch.8d34b31b3179@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.patch.8d34b31b3179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1257585551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4636,6 +4636,8 @@ self: super: with self; {
>  
>    hexdump = callPackage ../development/python-modules/hexdump { };
>  
> +  hfst-python = callPackage ../development/python-modules/hfst-python { };

```suggestion
  hfst = callPackage ../development/python-modules/hfst { };
```

the pypi name is without -python https://pypi.org/project/hfst/

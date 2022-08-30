From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepmenu: init at 1.2.2
Date: Tue, 30 Aug 2022 15:21:43 +0000
Message-ID: <163667.rc958623628@nixpkgs.nixlore.dev>
In-Reply-To: <163667.patch.0c5624ceb1f3@nixpkgs.nixlore.dev>
References: <163667@nixpkgs.nixlore.dev> <163667.patch.0c5624ceb1f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163667#discussion_r958623628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepmenu/default.nix b/pkgs/applications/misc/keepmenu/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    pykeepass
> +    pynput
> +  ];
> +
> +  doCheck = false;

Why are those disabled?

```suggestion
  doCheck = false;

  pythonImportsCheck = [ "keepmenu" ];
```

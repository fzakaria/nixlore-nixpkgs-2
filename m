From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g203-led: init at 20210508-git
Date: Mon, 14 Jun 2021 12:58:50 +0000
Message-ID: <126729.rc650923864@nixpkgs.nixlore.dev>
In-Reply-To: <126729.patch.eacb00cf2ee0@nixpkgs.nixlore.dev>
References: <126729@nixpkgs.nixlore.dev> <126729.patch.eacb00cf2ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126729#discussion_r650923864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/g203-led/default.nix b/pkgs/tools/misc/g203-led/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    ]))
> +  ];
> +
> +  postPatch = ''
> +    patchShebangs g203-led.py
> +  '';
> +
> +  doBuild = false;

```suggestion
  dontBuild = true;
```

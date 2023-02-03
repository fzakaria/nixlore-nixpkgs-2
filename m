From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xeus: init at 3.0.5
Date: Fri, 03 Feb 2023 07:03:02 +0000
Message-ID: <212112.rc1095418450@nixpkgs.nixlore.dev>
In-Reply-To: <212112.patch.b74b3cb87088@nixpkgs.nixlore.dev>
References: <212112@nixpkgs.nixlore.dev> <212112.patch.b74b3cb87088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212112#discussion_r1095418450
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xeus/default.nix b/pkgs/development/libraries/xeus/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    libuuid
> +    xtl
> +  ];
> +
> +  cmakeFlags = [
> +    "-DXEUS_BUILD_TESTS=ON"
> +  ];
> +  doCheck = true;

Leave a empty line here as a logical separation between build and check.
```suggestion
  ];

  doCheck = true;
```

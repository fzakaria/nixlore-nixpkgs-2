From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zombietrackergps: init at 1.01
Date: Fri, 09 Oct 2020 19:47:31 +0000
Message-ID: <98689.rc502639724@nixpkgs.nixlore.dev>
In-Reply-To: <98689.patch.40cf550bfb60@nixpkgs.nixlore.dev>
References: <98689@nixpkgs.nixlore.dev> <98689.patch.40cf550bfb60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98689#discussion_r502639724
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ldutils/default.nix b/pkgs/development/libraries/ldutils/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    qtsvg
> +  ];
> +
> +  nativeBuildInputs = [
> +    qmake
> +  ];
> +
> +  preConfigure = ''

Can just set
```nix
LDUTILS_LIB=placeholder "out";
LDUTILS_INCLUDE=placeholder "out";
```

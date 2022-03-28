From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logiops: init at 0.2.3
Date: Mon, 28 Mar 2022 12:05:44 +0000
Message-ID: <165936.rc836354589@nixpkgs.nixlore.dev>
In-Reply-To: <165936.patch.d999e4810287@nixpkgs.nixlore.dev>
References: <165936@nixpkgs.nixlore.dev> <165936.patch.d999e4810287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165936#discussion_r836354589
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/logiops/default.nix b/pkgs/misc/drivers/logiops/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "logiops";
> +    rev = "v${version}";
> +    sha256 = "sha256-1v728hbIM2ODtB+r6SYzItczRJCsbuTvhYD2OUM1+/E=";
> +  };
> +
> +  patches = [
> +    ./0001-Ignore-pkg-config-when-installing-systemd-unit.patch
> +  ];

```suggestion
PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
```

patch not needed

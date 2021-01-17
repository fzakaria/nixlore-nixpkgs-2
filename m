From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumatui: init at 0.1.16
Date: Sun, 17 Jan 2021 23:59:03 +0000
Message-ID: <91644.rc559259592@nixpkgs.nixlore.dev>
In-Reply-To: <91644.patch.fdc6a542d0f2@nixpkgs.nixlore.dev>
References: <91644@nixpkgs.nixlore.dev> <91644.patch.fdc6a542d0f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91644#discussion_r559259592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rumatui/default.nix b/pkgs/applications/networking/instant-messengers/rumatui/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "rumatui";
> +    rev = version;
> +    sha256 = "1azqqcb1bgaa9gnb8ym7xfghh7i9wrn188bdzwnlfcdaj16i8rf3";
> +  };
> +
> +  cargoSha256 = "08819s3c188wdmd5zwp2ca596abygrs014i0slccipwd2l59ci0m";
> +
> +  nativeBuildInputs = [ pkgconfig ];

```suggestion
  nativeBuildInputs = [ pkg-config ];
```

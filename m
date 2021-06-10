From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vgmstream: init at r1050-3738-g7cfa1f29
Date: Thu, 10 Jun 2021 18:48:03 +0000
Message-ID: <125492.rc649438501@nixpkgs.nixlore.dev>
In-Reply-To: <125492.patch.f944cc7668d9@nixpkgs.nixlore.dev>
References: <125492@nixpkgs.nixlore.dev> <125492.patch.f944cc7668d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125492#discussion_r649438501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vgmstream/default.nix b/pkgs/applications/audio/vgmstream/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  buildInputs = [ mpg123 ffmpeg libvorbis libao jansson ];
> +
> +  ##
> +  # There's no nice way to build the audacious plugin without
> +  # a circular dependency.
> +  ##
> +  cmakeFlags = [ "-DBUILD_AUDACIOUS=OFF" ];

```suggestion
  # There's no nice way to build the audacious plugin without a circular dependency
  cmakeFlags = [ "-DBUILD_AUDACIOUS=OFF" ];
```

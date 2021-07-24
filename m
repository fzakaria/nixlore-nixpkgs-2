From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_vulkan:_1.2.162.0_=E2=86=92_1.2.176.0?=
Date: Sat, 24 Jul 2021 03:21:13 +0000
Message-ID: <122061.rc675939821@nixpkgs.nixlore.dev>
In-Reply-To: <122061.rc628403676@nixpkgs.nixlore.dev>
References: <122061@nixpkgs.nixlore.dev> <122061.rc628403676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122061#discussion_r675939821
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
> @@ -1,23 +1,22 @@
> [...]
>      repo = "Vulkan-Loader";
>      rev = "sdk-${version}";
> -    sha256 = "0w9i2pliw4ccmjyfzff4i2f3hxwsfd54jg7ahv2v634qmx59bsbi";
> +    sha256 = "0b0gn4p1nz4m1lmfm8hf8xyw2fkk6c7iq6c9lg57i8z0l8crwa57";
>    };
>  
> -  nativeBuildInputs = [ pkg-config cmake ];
> -  buildInputs = [ python3 xlibsWrapper libxcb libXrandr libXext wayland ];

lgtm!

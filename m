From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] murmur: Deprecate old name
Date: Tue, 18 Jan 2022 19:35:57 +0000
Message-ID: <140147.rc787088402@nixpkgs.nixlore.dev>
In-Reply-To: <140147.rc720488019@nixpkgs.nixlore.dev>
References: <140147@nixpkgs.nixlore.dev> <140147.rc720488019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140147#discussion_r787088402
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -72,66 +49,49 @@ let
> [...]
> -    ];
> +      "-D server=OFF"
> +      "-D bundled-celt=ON"
> +      "-D bundled-opus=OFF"
> +      "-D bundled-speex=OFF"
> +      "-D bundle-qt-translations=OFF"
> +      "-D update=OFF"
> +      "-D overlay-xcompile=OFF"

won't enable this for now.

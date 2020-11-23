From: "CoelacanthusHex" <CoelacanthusHex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Mon, 23 Nov 2020 12:01:37 +0000
Message-ID: <104658.rc528653689@nixpkgs.nixlore.dev>
In-Reply-To: <104658.patch.208b419ab518@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.patch.208b419ab518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r528653689
X-GitHub-Login: CoelacanthusHex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix
> @@ -0,0 +1,37 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    extra-cmake-modules
> +  ];
> +
> +  buildInputs = [
> +    fcitx5
> +    lua5_3

Is it possible to set the lua version to be selectable by the user？

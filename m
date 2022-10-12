From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pyqt6-webengine: init
Date: Wed, 12 Oct 2022 05:14:04 +0000
Message-ID: <194833.rc993004331@nixpkgs.nixlore.dev>
In-Reply-To: <194833.patch.c6c52c521f50@nixpkgs.nixlore.dev>
References: <194833@nixpkgs.nixlore.dev> <194833.patch.c6c52c521f50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194833#discussion_r993004331
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -94,14 +116,15 @@ in mkDerivationWith python3Packages.buildPythonApplication rec {
>  
>      # Install icons
>      for i in 16 24 32 48 64 128 256 512; do
> -        install -Dm644 "icons/qutebrowser-''${i}x''${i}.png" \
> +        install -Dm644 "qutebrowser/icons/qutebrowser-''${i}x''${i}.png" \

This breaks the build of qutebrowser without Qt6.

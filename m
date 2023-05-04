From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: 1.77.3 -> 1.78.0
Date: Thu, 04 May 2023 08:34:34 +0000
Message-ID: <229848.rc1184710642@nixpkgs.nixlore.dev>
In-Reply-To: <229848.patch.0d108189c782@nixpkgs.nixlore.dev>
References: <229848@nixpkgs.nixlore.dev> <229848.patch.0d108189c782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229848#discussion_r1184710642
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -135,9 +135,6 @@ let
>  
>        # this fixes bundled ripgrep
>        chmod +x resources/app/node_modules/@vscode/ripgrep/bin/rg
> -
> -      # see https://github.com/gentoo/gentoo/commit/4da5959
> -      chmod +x resources/app/node_modules/node-pty/build/Release/spawn-helper

Doesn't seem necessary anymore? The file doesn't exist and everything seems to work fine.

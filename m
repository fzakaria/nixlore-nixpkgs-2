From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: 1.77.3 -> 1.78.0
Date: Thu, 04 May 2023 08:43:19 +0000
Message-ID: <229848.rc1184721757@nixpkgs.nixlore.dev>
In-Reply-To: <229848.rc1184710642@nixpkgs.nixlore.dev>
References: <229848@nixpkgs.nixlore.dev> <229848.rc1184710642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229848#discussion_r1184721757
X-GitHub-Login: bobby285271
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

I think this is used to fix opening terminal (https://github.com/NixOS/nixpkgs/pull/214666). If that opens I guess this is fine, but this `generic.nix` file is also used by vscodium so we probably want to do a vscodium update also.

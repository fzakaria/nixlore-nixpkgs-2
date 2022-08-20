From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.combinePackages: refactor
Date: Sat, 20 Aug 2022 20:45:00 +0000
Message-ID: <187118.rc950739453@nixpkgs.nixlore.dev>
In-Reply-To: <187118.rc949700178@nixpkgs.nixlore.dev>
References: <187118@nixpkgs.nixlore.dev> <187118.rc949700178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187118#discussion_r950739453
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
> @@ -3,18 +3,29 @@ packages:
>  let cli = builtins.head packages;

Maybe instead of adding a separate comment, we should get the SDK with the largest version from the arguments? I don't see a reason for not leaving the highest SDK as the CLI, so I think this might warrant some further discussion

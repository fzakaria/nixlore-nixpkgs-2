From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.combinePackages: refactor
Date: Sat, 20 Aug 2022 20:43:11 +0000
Message-ID: <187118.rc950739237@nixpkgs.nixlore.dev>
In-Reply-To: <187118.rc949700178@nixpkgs.nixlore.dev>
References: <187118@nixpkgs.nixlore.dev> <187118.rc949700178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187118#discussion_r950739237
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
> @@ -3,18 +3,29 @@ packages:
>  let cli = builtins.head packages;

I see, thing is, the runtimes also do have a CLI, although if you aren't combining SDKs I don't really see much use for this other than combining different runtimes for running different programs (although for that, `buildDotnetModule` would be more indicated).

I'm adding the todo comment

From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.combinePackages: refactor
Date: Sat, 20 Aug 2022 16:15:37 +0000
Message-ID: <187118.rc950712561@nixpkgs.nixlore.dev>
In-Reply-To: <187118.rc949700178@nixpkgs.nixlore.dev>
References: <187118@nixpkgs.nixlore.dev> <187118.rc949700178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187118#discussion_r950712561
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/combine-packages.nix b/pkgs/development/compilers/dotnet/combine-packages.nix
> @@ -3,18 +3,29 @@ packages:
>  let cli = builtins.head packages;

Alright, fair enough. I do think a breaking change is warranted as its not clear what CLI is used when looking purely at derivation that uses this function. You'll always want an CLI anyways, making it a more clear destination between it and combined packages seems valuable to me.

That doesn't need to happen now though, could you maybe add a todo comment?

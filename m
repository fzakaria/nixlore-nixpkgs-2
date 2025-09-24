From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ue5: init at 5.0.1
Date: Wed, 24 Sep 2025 08:47:59 +0000
Message-ID: <170443.rc2375036634@nixpkgs.nixlore.dev>
In-Reply-To: <170443.rc2373544246@nixpkgs.nixlore.dev>
References: <170443@nixpkgs.nixlore.dev> <170443.rc2373544246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170443#discussion_r2375036634
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ue5/unwrapped.nix b/pkgs/games/ue5/unwrapped.nix
> @@ -0,0 +1,95 @@
> [...]
> +  pname = "ue5-unwrapped";
> +  version = "5.0.1";
> +
> +  sourceRoot = "UnrealEngine-${version}-release";
> +
> +  src = requireFile {
> +    name = "${sourceRoot}.zip";
> +    url = "https://github.com/EpicGames/UnrealEngine/releases/tag/${version}-release";

> Open it in a private window, or try curl on it. You have to be a member of the Epic Games Organization. It might be smarter to open up a Pull Request on their side or to create a seperate repository. Also is Unreal Engine working out of the box from Epic Games Store, might be worth a try to install it there?

You can import the source with one command in nix store, but yes you need to have access to Epic Games Organization. 

I ask also to use the Linux binary, but Unreal Engine have a lot of dependencies, and it can be very complex to patch it manually for NixOS.

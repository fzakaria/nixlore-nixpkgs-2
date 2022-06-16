From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 16 Jun 2022 13:36:46 +0000
Message-ID: <177578.rc899091998@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc899004094@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc899004094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r899091998
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/default.nix b/pkgs/development/tools/godot/mono/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +    buildDescription = "mono build";
> +  };
> +
> +  nativeBuildInputs = base.nativeBuildInputs ++ [
> +    mono
> +    dotnet-sdk
> +    nuget-to-nix # Not needed to build, but used manually inside a development shell after buildPhase to generate deps.nix.

True.  I'll do that.  Thanks for the suggestion

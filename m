From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Tue, 02 Aug 2022 22:39:59 +0000
Message-ID: <177578.rc936082468@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc935028457@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc935028457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r936082468
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -1,103 +1,146 @@
> [...]
> +    runHook postInstall
>    '';
>  
>    meta = with lib; {
>      homepage = "https://godotengine.org";
> -    description = "Free and Open Source 2D and 3D game engine";
> +    description =
> +      "Free and Open Source 2D and 3D game engine" +

You're right, it's too much code because a just as good description format would allow for simpler code.  Simplifying.

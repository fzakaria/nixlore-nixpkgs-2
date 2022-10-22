From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sat, 22 Oct 2022 19:50:40 +0000
Message-ID: <177578.rc1002567224@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc1002530161@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc1002530161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r1002567224
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -1,108 +1,136 @@
> [...]
> -  '';
> +  buildDescription = "x11 tools";
> +  buildPlatform = "x11";
> +  shouldBuildTools = true;
> +  buildTarget = "release_debug";
>  
> -  outputs = [ "out" "dev" "man" ];
> +  sconsFlags = [

I'll try it

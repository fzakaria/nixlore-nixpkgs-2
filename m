From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Tue, 02 Aug 2022 22:28:57 +0000
Message-ID: <177578.rc936077143@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc935026897@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc935026897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r936077143
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -1,103 +1,146 @@
> [...]
>  
> -  outputs = [ "out" "dev" "man" ];
> +  shouldInstallBin = true;
> +  shouldInstallShortcut = true;
> +  shouldInstallHeaders = true;
> +  shouldInstallManual = true;
> +
> +  outputs = []

Will fix.

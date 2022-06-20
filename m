From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Mon, 20 Jun 2022 18:41:13 +0000
Message-ID: <177578.rc901932917@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901158428@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901158428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901932917
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/export-templates.nix b/pkgs/development/tools/godot/mono/export-templates.nix
> @@ -0,0 +1,25 @@
> +{ godot-mono, lib }:
> +
> +# https://docs.godotengine.org/en/stable/development/compiling/compiling_with_mono.html#export-templates

I'm okay with that.  I'll make this change, both for `godot/mono/export-templates.nix` and `godot/export-templates.nix`.

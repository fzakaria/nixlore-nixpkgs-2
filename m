From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Wed, 17 Aug 2022 22:35:14 +0000
Message-ID: <177578.rc948496737@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc947828878@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc947828878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r948496737
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/export-templates.nix b/pkgs/development/tools/godot/mono/export-templates.nix
> @@ -0,0 +1,14 @@
> +{ godot-mono }:
> +
> +godot-mono.overrideAttrs (self: base: {
> +  pname = "godot-mono-export-templates";
> +  buildDescription = "mono export templates";
> +  shouldBuildTools = false;
> +  buildTarget = "release";
> +  godotBinInstallPath = "share/godot/templates/${self.version}.stable";

Makes sense, I'll make this fix.

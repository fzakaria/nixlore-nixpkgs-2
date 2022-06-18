From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sat, 18 Jun 2022 18:39:27 +0000
Message-ID: <177578.rc901004603@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc900017065@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc900017065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901004603
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/make-deps.nix b/pkgs/development/tools/godot/mono/make-deps.nix
> @@ -0,0 +1,56 @@
> [...]
> +# or:
> +#
> +# $ nix develop <path-to-nixpkgs>#godot-mono.make-deps
> +# $ eval "$makeDepsPhase"
> +#
> +# If successful, the final line of output will provide the path to the deps.nix in a temp folder.
> +
> +godot-mono.overrideAttrs (self: base: {

I don't think it's really hacky. Looks fine IMO.

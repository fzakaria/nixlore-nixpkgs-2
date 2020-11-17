From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vulkan-tools-lunarg: init at 1.2.141.0
Date: Tue, 17 Nov 2020 07:09:00 +0000
Message-ID: <103957.rc524925370@nixpkgs.nixlore.dev>
In-Reply-To: <103957.rc524434598@nixpkgs.nixlore.dev>
References: <103957@nixpkgs.nixlore.dev> <103957.rc524434598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103957#discussion_r524925370
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-tools-lunarg/default.nix b/pkgs/tools/graphics/vulkan-tools-lunarg/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +assert version == vulkan-headers.version;
> +
> +stdenv.mkDerivation rec {
> +  pname = "vulkan-tools-lunarg";
> +  # The version must match that in vulkan-headers
> +  inherit version;
> +
> +  src = fetchFromGitHub {

Good idea, done!

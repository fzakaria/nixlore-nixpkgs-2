From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixinsight: init at 1.8.8-12
Date: Mon, 24 Jan 2022 20:07:42 +0000
Message-ID: <155159.rc791111966@nixpkgs.nixlore.dev>
In-Reply-To: <155159.patch.41075e290047@nixpkgs.nixlore.dev>
References: <155159@nixpkgs.nixlore.dev> <155159.patch.41075e290047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155159#discussion_r791111966
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pixinsight/default.nix b/pkgs/applications/graphics/pixinsight/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +, qt3d, mlt
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pixinsight";
> +  version = "1.8.8-12";
> +
> +  src = requireFile rec {

Could you add the `message` attribute, explaining where to get this file? For example, see https://github.com/NixOS/nixpkgs/blob/1b1fe46bb1f2d86cd47353c8d921f6c09677b294/pkgs/games/sm64ex/default.nix#L13

Might be nice to explain how to add it to the store as well.

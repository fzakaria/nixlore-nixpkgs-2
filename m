From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitti3: init at unstable-2021-09-11
Date: Sat, 20 May 2023 18:26:49 +0000
Message-ID: <233039.rc1199644532@nixpkgs.nixlore.dev>
In-Reply-To: <233039.patch.249261f0dde3@nixpkgs.nixlore.dev>
References: <233039@nixpkgs.nixlore.dev> <233039.patch.249261f0dde3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233039#discussion_r1199644532
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/kitti3.nix b/pkgs/applications/window-managers/i3/kitti3.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = pname;
> +    rev = "f9f94c8b9f8b61a9d085206ada470cfe755a2a92";
> +    hash = "sha256-bcIzbDpIe2GKS9EcVqpjwz0IG2ixNMn06OIQpZ7PeH0=";
> +  };
> +
> +  patches = [
> +    # Fixes `build-system` not being specified in `pyproject.toml`
> +    # https://github.com/LandingEllipse/kitti3/pull/25

Looks like upstream is pretty dead, we could just put the patch in nixpkgs.

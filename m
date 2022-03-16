From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decoder: init at 0.2.2
Date: Wed, 16 Mar 2022 09:41:57 +0000
Message-ID: <164356.rc827807467@nixpkgs.nixlore.dev>
In-Reply-To: <164356.patch.5cf6b079618f@nixpkgs.nixlore.dev>
References: <164356@nixpkgs.nixlore.dev> <164356.patch.5cf6b079618f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164356#discussion_r827807467
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/decoder/default.nix b/pkgs/applications/graphics/decoder/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +, wrapGAppsHook
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "decoder";
> +  version = "0.2.2";
> +
> +  src = fetchgit {

Could we use `fetchFromGitLab` here?

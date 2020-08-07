From: "elkowar" <elkowar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipr: init at 0.0.12
Date: Fri, 07 Aug 2020 16:57:05 +0000
Message-ID: <94810.rc467158430@nixpkgs.nixlore.dev>
In-Reply-To: <94810.rc466759158@nixpkgs.nixlore.dev>
References: <94810@nixpkgs.nixlore.dev> <94810.rc466759158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94810#discussion_r467158430
X-GitHub-Login: elkowar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pipr/default.nix b/pkgs/applications/misc/pipr/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, bubblewrap
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "pipr";
> +  version = "v0.0.12";
> +
> +  src = fetchFromGitHub {

generally yes. In this case, I'm planning on moving my projects over to github completely in the near future, so i makes sense to directly use github. If using a mirror in general is an issue, I can use gitlab here of course

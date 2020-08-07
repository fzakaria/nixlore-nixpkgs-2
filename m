From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipr: init at 0.0.12
Date: Fri, 07 Aug 2020 17:27:44 +0000
Message-ID: <94810.rc467173728@nixpkgs.nixlore.dev>
In-Reply-To: <94810.rc466759158@nixpkgs.nixlore.dev>
References: <94810@nixpkgs.nixlore.dev> <94810.rc466759158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94810#discussion_r467173728
X-GitHub-Login: mweinelt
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

Whatever works for you.

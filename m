From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hunter: init at 1.3.5
Date: Fri, 23 Apr 2021 23:25:32 +0000
Message-ID: <120084.rc619539849@nixpkgs.nixlore.dev>
In-Reply-To: <120084.rc618906236@nixpkgs.nixlore.dev>
References: <120084@nixpkgs.nixlore.dev> <120084.rc618906236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120084#discussion_r619539849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hunter/default.nix b/pkgs/applications/misc/hunter/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "hunter";
> +  version = "1.3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "06kellyjac";
> +    repo = "hunter";
> +    rev = "2484f0db580bed1972fd5000e1e949a4082d2f01";

Please fetch the release and the two commits as patches instead of fetching the fork branch. Adding an other rust version just for this package is a bit overkill.

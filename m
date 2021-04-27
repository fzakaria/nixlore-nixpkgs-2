From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hunter: init at 1.3.5
Date: Tue, 27 Apr 2021 12:46:33 +0000
Message-ID: <120084.rc621173436@nixpkgs.nixlore.dev>
In-Reply-To: <120084.rc618906236@nixpkgs.nixlore.dev>
References: <120084@nixpkgs.nixlore.dev> <120084.rc618906236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120084#discussion_r621173436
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

* ``020-05-25-unstable``

> I found something interesing: even if owner = "rabite0", specifying the latest commit from 06kellyjac's fork results in fetching that version of the repo and it builds just fine.

GitHub thought this is a good "feature" but it is just a security nightmare. Please fetch the commit from the repo where it belongs/originates to.

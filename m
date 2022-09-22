From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 1.0.0 -> 3.1.0
Date: Thu, 22 Sep 2022 19:08:52 +0000
Message-ID: <186316.c1255438813@nixpkgs.nixlore.dev>
In-Reply-To: <186316@nixpkgs.nixlore.dev>
References: <186316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186316#issuecomment-1255438813
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Sandro (2022-09-22 15:17:40)
> @SuperSandro2000 commented on this pull request.
> -  yarnNix = ./yarn-dependencies.nix;
> +  offlineCache = fetchYarnDeps {
> +    yarnLock = "${src}/yarn.lock";
> +    sha256 = "sha256-UPhibxSqadu69OfY0FheXxRWK7H2SU+6awzUp8kGo4I=";
> 
> This isn't automatically updated at the moment, right?

I don't think it's automatically updated.
Running `./generate.sh` is also still necessary to update the
package.json.

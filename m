From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomod2nix: init at 1.5.0
Date: Tue, 30 Aug 2022 13:08:21 +0000
Message-ID: <188272.rc958458772@nixpkgs.nixlore.dev>
In-Reply-To: <188272.r1090277095@nixpkgs.nixlore.dev>
References: <188272@nixpkgs.nixlore.dev> <188272.r1090277095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188272#discussion_r958458772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomod2nix/src.json b/pkgs/development/tools/gomod2nix/src.json
> @@ -0,0 +1 @@
> +{"owner": "tweag", "repo": "gomod2nix", "sha256": "0bgr7h1clfyfl5l25h65nhcw0d0drf77zw0v1p5fjdymiqb0yk8j", "rev": "v1.4.0"}

I am not really a fan of extracting such basic data about a package into a json file. Leaving that inside the package would be my preference. We also have good tooling already to update those information like nix-update. Accessing the attributes from fetchFromGitHub should also be possible otherwise I'd rather passthru more there.

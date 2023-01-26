From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-sim: init at 0.1.2
Date: Thu, 26 Jan 2023 12:30:17 +0000
Message-ID: <212680.rc1087800087@nixpkgs.nixlore.dev>
In-Reply-To: <212680.patch.1a5d05dcc026@nixpkgs.nixlore.dev>
References: <212680@nixpkgs.nixlore.dev> <212680.patch.1a5d05dcc026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212680#discussion_r1087800087
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-sim/default.nix b/pkgs/applications/version-management/git-sim/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    gitpython
> +    manim
> +    opencv4
> +  ];
> +
> +  doCheck = false;

Missing comment, why they're disabled.

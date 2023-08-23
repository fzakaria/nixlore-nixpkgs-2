From: "rayanpiro" <rayanpiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.dagger-io: init at 0.6.1
Date: Wed, 23 Aug 2023 20:52:09 +0000
Message-ID: <236916.rc1303529528@nixpkgs.nixlore.dev>
In-Reply-To: <236916.rc1299814899@nixpkgs.nixlore.dev>
References: <236916@nixpkgs.nixlore.dev> <236916.rc1299814899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236916#discussion_r1303529528
X-GitHub-Login: rayanpiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dagger-io/default.nix b/pkgs/development/python-modules/dagger-io/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  disabled = pythonOlder "3.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "dagger";
> +    repo = "dagger";
> +    rev = "v${version}";
> +    hash = "sha256-9QQ6aDCkTWNq5KOSGF6FH6UQrOYa51ctW3CMcGrCJAQ=";
> +  } + "/sdk/python";

I've no idea of how can I reference the source/sdk/python of another nixpkg.

The existing dagger package I think is the CLI tool. So I've assumed that I've to fetch from github the python sdk from the dagger-io repository to build the package. I just guided myself with other nixpkgs that does similar.

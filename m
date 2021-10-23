From: "cassandracomar" <cassandracomar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Sat, 23 Oct 2021 22:09:51 +0000
Message-ID: <141883.rc735035041@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.a083ad8d3e7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r735035041
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/6.2/default.nix b/pkgs/development/libraries/qt-6/6.2/default.nix
> @@ -0,0 +1,251 @@
> [...]
> +        sha256 = "0x8rng96h19xirn7qkz3lydal6v4vn00bcl0s3brz36dfs0z8wpg";
> +      };
> +      version = "5.212.0-alpha4";
> +    };
> +    qtwebengine =
> +      let
> +        branchName = "6.2.6";
> +        rev = "v${branchName}-lts";

this tag doesn't exist on the repo from what I can tell. latest is `v6.2.0`, with no -lts tag.

guessing the qtwebkit definition before this won't work for similar reasons.

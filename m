From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrfs-heatmap: 8 -> 9; python.pkgs.btrfs: 11 -> 12
Date: Sun, 25 Apr 2021 22:21:53 +0000
Message-ID: <119753.rc619887967@nixpkgs.nixlore.dev>
In-Reply-To: <119753.rc619807513@nixpkgs.nixlore.dev>
References: <119753@nixpkgs.nixlore.dev> <119753.rc619807513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119753#discussion_r619887967
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/btrfs/default.nix b/pkgs/development/python-modules/btrfs/default.nix
> @@ -1,17 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "knorrie";
> +    repo = "python-btrfs";
> +    rev = "v${version}";
> +    sha256 = "sha256-ZQSp+pbHABgBTrCwC2YsUUXAf/StP4ny7MEhBgCRqgE=";
>    };
>  
> +  doCheck = false;

it's a bot suggestion
https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md

clarified it's because there's no tests

From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.ydata-profiling: init at 4.8.3
Date: Sat, 01 Apr 2023 13:02:03 +0000
Message-ID: <224144.rc1155108463@nixpkgs.nixlore.dev>
In-Reply-To: <224144.rc1155106078@nixpkgs.nixlore.dev>
References: <224144@nixpkgs.nixlore.dev> <224144.rc1155106078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224144#discussion_r1155108463
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/visions/default.nix b/pkgs/development/python-modules/visions/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  version = "unstable-2022-09-30";
> +  disabled = pythonOlder "3.6";
> +
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "dylan-profiler";
> +    repo = pname;

Since `repo` and `pname` are not semantically the same, it is better not to reuse variables.

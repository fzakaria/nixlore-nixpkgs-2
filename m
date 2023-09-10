From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openpgp-card-tools: 0.9.3 -> 0.9.4
Date: Sun, 10 Sep 2023 22:05:38 +0000
Message-ID: <254450.rc1320868781@nixpkgs.nixlore.dev>
In-Reply-To: <254450.patch.e9d19aa4df18@nixpkgs.nixlore.dev>
References: <254450@nixpkgs.nixlore.dev> <254450.patch.e9d19aa4df18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254450#discussion_r1320868781
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/openpgp-card-tools/default.nix b/pkgs/tools/security/openpgp-card-tools/default.nix
> @@ -12,14 +12,17 @@
> [...]
> -    sha256 = "sha256-F+j8bK0sBBLWlQzLAcvl6BdiI3Dy8ollwTpL7929nJ8=";
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "openpgp-card";
> +    repo = "openpgp-card-tools";
> +    rev = "v${version}";
> +    hash = "sha256-ISIABjuh0BC6OUFa5I9Wou+av7Dp4bZH8Aazi6x7cqY=";
>    };

`fetchCrate` doesn't work any more?

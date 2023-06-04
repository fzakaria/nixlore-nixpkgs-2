From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fugashi: init at 1.2.1
Date: Sun, 04 Jun 2023 01:45:03 +0000
Message-ID: <235798.rc1216038896@nixpkgs.nixlore.dev>
In-Reply-To: <235798.patch.89fac5de5079@nixpkgs.nixlore.dev>
References: <235798@nixpkgs.nixlore.dev> <235798.patch.89fac5de5079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235798#discussion_r1216038896
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fugashi/default.nix b/pkgs/development/python-modules/fugashi/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "fugashi";
> +  version = "1.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "polm";
> +    repo = pname;
> +    rev = "57e4c28d2caa9893778316a1f038df18eb92ffae";
> +    sha256 = "sha256-VDqRhJiNDbKFE284EAUS0d5T9cl8kgyHjh+r/HjjDY8=";

```suggestion
    repo = "fugashi";
    rev = "refs/tags/v${version}";
    hash = "sha256-VDqRhJiNDbKFE284EAUS0d5T9cl8kgyHjh+r/HjjDY8=";
```

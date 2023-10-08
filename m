From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyod: init at 1.1.0
Date: Sun, 08 Oct 2023 09:21:41 +0000
Message-ID: <259610.rc1349659757@nixpkgs.nixlore.dev>
In-Reply-To: <259610.patch.4832011de4ca@nixpkgs.nixlore.dev>
References: <259610@nixpkgs.nixlore.dev> <259610.patch.4832011de4ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259610#discussion_r1349659757
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyod/default.nix b/pkgs/development/python-modules/pyod/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  };
> +
> +  patches = [
> +    # Fix ImportError: cannot import name 'DistanceMetric' from 'sklearn.neighbors' error
> +    (fetchpatch {
> +      name = "fix-sklearn-distancemetric.patch";
> +      url = "https://github.com/yzhao062/pyod/pull/513/commits/55ff0d45545da60237642d6d52d086ea4e33cd08.patch";
> +      sha256 = "sha256-kMSYnMvXn2rEIuNHr1GjskF25yyzEh9UrVeSW3xnb0k=";

```suggestion
      hash = "sha256-kMSYnMvXn2rEIuNHr1GjskF25yyzEh9UrVeSW3xnb0k=";
```

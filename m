From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.prophet: init at 1.1.4
Date: Mon, 17 Jul 2023 04:00:05 +0000
Message-ID: <242952.rc1264820259@nixpkgs.nixlore.dev>
In-Reply-To: <242952.patch.bb4172634d35@nixpkgs.nixlore.dev>
References: <242952@nixpkgs.nixlore.dev> <242952.patch.bb4172634d35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242952#discussion_r1264820259
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prophet/default.nix b/pkgs/development/python-modules/prophet/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-pbJ0xL5wDZ+rKgtQQTJPsB1Mu2QXo3S9MMpiYkURsz0=";
> +  };
> +
> +  patches = [
> +    # TODO: remove when bumping version from 1.1.4
> +    (fetchpatch {
> +      name = "Fix setup.py stan file temp destination";

```suggestion
      name = "fix-setup_py-stan-file-temp-destination.patch";
```
name is a file name

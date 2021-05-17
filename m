From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dduper: init at v0.04
Date: Mon, 17 May 2021 00:10:59 +0000
Message-ID: <123089.rc633159792@nixpkgs.nixlore.dev>
In-Reply-To: <123089.patch.ec2c8dfc2bd0@nixpkgs.nixlore.dev>
References: <123089@nixpkgs.nixlore.dev> <123089.patch.ec2c8dfc2bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123089#discussion_r633159792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dduper/default.nix b/pkgs/tools/filesystems/dduper/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +      repo = "${pname}";
> +      rev = "${version}";
> +      sha256 = "09ncdawxkffldadqhfblqlkdl05q2qmywxyg6p61fv3dr2f2v5wm";
> +    };
> +
> +  buildInputs = [
> +      btrfsProgsPatched
> +      py3

```suggestion
    btrfsProgsPatched
    py3
```

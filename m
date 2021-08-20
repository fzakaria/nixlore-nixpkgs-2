From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] purism-ectool: init at 0.3.5
Date: Fri, 20 Aug 2021 21:22:31 +0000
Message-ID: <134999.rc693225585@nixpkgs.nixlore.dev>
In-Reply-To: <134999.patch.ea4302c83008@nixpkgs.nixlore.dev>
References: <134999@nixpkgs.nixlore.dev> <134999.patch.ea4302c83008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134999#discussion_r693225585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/purism/ectool.nix b/pkgs/os-specific/linux/purism/ectool.nix
> @@ -0,0 +1,28 @@
> +{ lib, fetchgit, rustPlatform, udev, pkg-config }:
> +let
> +
> +  gitsrc = fetchgit {
> +      url = "https://source.puri.sm/firmware/librem-ec.git";
> +      rev = "05d9990d7500e1cf3d09844407f77cb64c049a12";
> +      sha256 = "145x8v5zmc9vp9hci0hf3lczyi1bf8hj4bawyy5vgy8bpvdsjgk7";
> +    };

```suggestion
  gitsrc = fetchgit {
    url = "https://source.puri.sm/firmware/librem-ec.git";
    rev = "05d9990d7500e1cf3d09844407f77cb64c049a12";
    sha256 = "145x8v5zmc9vp9hci0hf3lczyi1bf8hj4bawyy5vgy8bpvdsjgk7";
  };
```
also this should use fetchFromGitLab.

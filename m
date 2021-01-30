From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah: 1.19.2 -> 1.19.3
Date: Sat, 30 Jan 2021 01:41:15 +0000
Message-ID: <111231.rc567176992@nixpkgs.nixlore.dev>
In-Reply-To: <111231.rc567176215@nixpkgs.nixlore.dev>
References: <111231@nixpkgs.nixlore.dev> <111231.rc567176215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111231#discussion_r567176992
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/buildah/default.nix b/pkgs/development/tools/buildah/default.nix
> @@ -14,13 +14,13 @@
> [...]
>      owner = "containers";
>      repo = "buildah";
>      rev = "v${version}";
> -    sha256 = "1gak5m4n4bfji1hcv8y5lj1m8a39rars8igqxdr89d2i45dkpbx0";
> +    sha256 = "sha256-mHr+FuDMxLA5Y7BNbDN75mdHVP6Ah1/S5vXg6cC/dcE=";
>    };
>  
>    outputs = [ "out" "man" ];

`installManPage` doesn't handle the compression, IIRC it's done automatically by `stdenv`.

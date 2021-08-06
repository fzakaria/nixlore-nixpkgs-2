From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jiri: init at unstable-2022-07-26
Date: Fri, 06 Aug 2021 07:36:31 +0000
Message-ID: <132847.rc684016691@nixpkgs.nixlore.dev>
In-Reply-To: <132847.patch.80348f61b1de@nixpkgs.nixlore.dev>
References: <132847@nixpkgs.nixlore.dev> <132847.patch.80348f61b1de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132847#discussion_r684016691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/jiri/default.nix b/pkgs/applications/version-management/jiri/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +      sha256 = "11f35gni1dzb5lvdy1dcx9zk0m5jb2bb9jmq2c8kx2brrhcdlzdv";
> +    };
> +    "${version}-x86_64-darwin" = fetchurl {
> +      name= "git_revision-${revision}.zip";
> +      url = "${base}/mac-${x86_64}/+/git_revision:${revision}";
> +      sha256 = "c9dd2d345e91418a904094b4f0d64a0e872635c1aef6ed030c345632cf1cc626";
> +    };
> +  }

Please move this into a let in.

From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dm-tree: init at 0.1.6
Date: Sat, 11 Sep 2021 20:19:24 +0000
Message-ID: <137339.rc706666460@nixpkgs.nixlore.dev>
In-Reply-To: <137339.rc706607290@nixpkgs.nixlore.dev>
References: <137339@nixpkgs.nixlore.dev> <137339.rc706607290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137339#discussion_r706666460
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dm-tree/default.nix b/pkgs/development/python-modules/dm-tree/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "dm-tree";
> +  version = "0.1.6";
> +  format = "wheel";
> +
> +  # At the time of writing (8/19/21), there are releases for 3.6-3.9. Supporting
> +  # all of them is a pain, so we focus on 3.9, the current nixpkgs python3
> +  # version.
> +  disabled = !isPy39;

The good news is that the current master branch seems to have dropped bazel in favor of cmake which should be much easier to build from source. So we should take a stab at that on the next release.

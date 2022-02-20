From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo-rollouts: init at 1.1.1
Date: Sun, 20 Feb 2022 20:36:09 +0000
Message-ID: <160862.rc810681092@nixpkgs.nixlore.dev>
In-Reply-To: <160862.rc810468551@nixpkgs.nixlore.dev>
References: <160862@nixpkgs.nixlore.dev> <160862.rc810468551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160862#discussion_r810681092
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argo-rollouts/default.nix b/pkgs/applications/networking/cluster/argo-rollouts/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  vendorSha256 = "1rmw80lvs9qj2d195rvhzz8xrbx71dirv1c0grc113d18q609qwj";
> +
> +  # Disable tests since some test fail because of missing test data
> +  doCheck = false;
> +
> +  runVend = true;

`runVend` still needs to be removed and the `vendorSha256` needs to be updated.

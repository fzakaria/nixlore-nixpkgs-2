From: "psibi" <psibi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo-rollouts: init at 1.1.1
Date: Sun, 20 Feb 2022 13:53:20 +0000
Message-ID: <160862.rc810629480@nixpkgs.nixlore.dev>
In-Reply-To: <160862.rc810468551@nixpkgs.nixlore.dev>
References: <160862@nixpkgs.nixlore.dev> <160862.rc810468551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160862#discussion_r810629480
X-GitHub-Login: psibi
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

Ah, I see. Thanks!

> in this case it's not needed.

Cool, I'm marking this comment as resolved then. :-)

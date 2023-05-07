From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k8sgpt: init at 0.3.5
Date: Sun, 07 May 2023 13:15:55 +0000
Message-ID: <230061.rc1186851857@nixpkgs.nixlore.dev>
In-Reply-To: <230061.rc1186428523@nixpkgs.nixlore.dev>
References: <230061@nixpkgs.nixlore.dev> <230061.rc1186428523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230061#discussion_r1186851857
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k8sgpt/default.nix b/pkgs/applications/networking/cluster/k8sgpt/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "k8sgpt";
> +    rev = "v${version}";
> +    hash = "sha256:039yiwyh84l1dm6b4vzabv427kfpxj41bjs53cqq85xmqah34bdm";
> +  };
> +
> +  vendorHash = "sha256-nutpoc8UAPXgvBr4hUTYq9/d5OQXGOl3QNtaWhH9Cpw=";
> +
> +  CGO_ENABLED = 0;

I think I would prefer it if you could remove `CGO_ENABLED = 0;` so we can keep the nixpkgs default :)

But no worries if you don't want to.

Not blocking^^

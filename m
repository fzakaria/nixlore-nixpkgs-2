From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k8sgpt: init at 0.3.5
Date: Mon, 29 May 2023 04:28:36 +0000
Message-ID: <230061.rc1208865352@nixpkgs.nixlore.dev>
In-Reply-To: <230061.rc1207856658@nixpkgs.nixlore.dev>
References: <230061@nixpkgs.nixlore.dev> <230061.rc1207856658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230061#discussion_r1208865352
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k8sgpt/default.nix b/pkgs/applications/networking/cluster/k8sgpt/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  vendorHash = "sha256-nutpoc8UAPXgvBr4hUTYq9/d5OQXGOl3QNtaWhH9Cpw=";
> +
> +  CGO_ENABLED = 0;
> +
> +  ldflags = [
> +    "-s" "-w"
> +    "-X main.version=v${version}"

I think in some of my PRs Sandro suggested me to use this, I guess that's for compatibility purposes.

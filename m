From: "kranurag7" <kranurag7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k8sgpt: init at 0.3.5
Date: Sat, 27 May 2023 15:24:19 +0000
Message-ID: <230061.rc1208036068@nixpkgs.nixlore.dev>
In-Reply-To: <230061.rc1207856658@nixpkgs.nixlore.dev>
References: <230061@nixpkgs.nixlore.dev> <230061.rc1207856658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230061#discussion_r1208036068
X-GitHub-Login: kranurag7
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

@ivankovnatsky I'm not getting the date part. Is this how we specify the date while packaging in nix? Will it consider the time at which the package is being built?

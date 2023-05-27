From: "kranurag7" <kranurag7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k8sgpt: init at 0.3.5
Date: Sat, 27 May 2023 15:19:30 +0000
Message-ID: <230061.rc1208034781@nixpkgs.nixlore.dev>
In-Reply-To: <230061.rc1207846153@nixpkgs.nixlore.dev>
References: <230061@nixpkgs.nixlore.dev> <230061.rc1207846153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230061#discussion_r1208034781
X-GitHub-Login: kranurag7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k8sgpt/default.nix b/pkgs/applications/networking/cluster/k8sgpt/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "k8sgpt-ai";
> +    repo = "k8sgpt";
> +    rev = "v${version}";
> +    hash = "sha256:039yiwyh84l1dm6b4vzabv427kfpxj41bjs53cqq85xmqah34bdm";
> +  };
> +
> +  vendorHash = "sha256-nutpoc8UAPXgvBr4hUTYq9/d5OQXGOl3QNtaWhH9Cpw=";

@ivankovnatsky Thanks for updating the hash, but I `vendorHash` is preferred. Please check this [comment](https://github.com/NixOS/nixpkgs/pull/222164#discussion_r1142076424)

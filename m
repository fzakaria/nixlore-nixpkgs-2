From: "cmars" <cmars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubebuilder: init at 3.0.1
Date: Wed, 09 Jun 2021 16:58:02 +0000
Message-ID: <125242.rc648501191@nixpkgs.nixlore.dev>
In-Reply-To: <125242.rc648323624@nixpkgs.nixlore.dev>
References: <125242@nixpkgs.nixlore.dev> <125242.rc648323624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125242#discussion_r648501191
X-GitHub-Login: cmars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubebuilder/default.nix b/pkgs/applications/networking/cluster/kubebuilder/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +buildGoModule rec {
> +  pname = "kubebuilder";
> +  version = "3.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "kubernetes-sigs";
> +    repo = "kubebuilder";
> +    url = "https://github.com/kubernetes-sigs/kubebuilder.git";

Removed

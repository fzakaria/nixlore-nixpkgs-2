From: "zbioe" <zbioe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kumactl: init at 1.3.1
Date: Mon, 25 Oct 2021 21:43:28 +0000
Message-ID: <141858.rc735989198@nixpkgs.nixlore.dev>
In-Reply-To: <141858.rc730293549@nixpkgs.nixlore.dev>
References: <141858@nixpkgs.nixlore.dev> <141858.rc730293549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141858#discussion_r735989198
X-GitHub-Login: zbioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kumactl/default.nix b/pkgs/applications/networking/cluster/kumactl/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +buildGoModule {
> +  pname = "kumactl";
> +  version = "1.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "kumahq";
> +    repo = "kuma";
> +    rev = "662a276d42f623e6222099c35e752de61c294e8f";

nice, i changed it

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] eks-node-viewer: init at 0.2.0
Date: Mon, 06 Feb 2023 21:38:56 +0000
Message-ID: <210510.rc1097948678@nixpkgs.nixlore.dev>
In-Reply-To: <210510.rc1084670014@nixpkgs.nixlore.dev>
References: <210510@nixpkgs.nixlore.dev> <210510.rc1084670014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210510#discussion_r1097948678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/eks-node-viewer/default.nix b/pkgs/applications/networking/cluster/eks-node-viewer/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +buildGoModule rec {
> +  pname = "eks-node-viewer";
> +  version = "2022-12-10";
> +
> +  src = fetchFromGitHub {
> +    owner = "awslabs";
> +    repo = pname;
> +    rev = version;

For ofborg this is not working https://logs.nix.ci/?key=nixos/nixpkgs.210510&attempt_id=35fd350a-60b9-4a4c-a227-c8f2a5c45d17

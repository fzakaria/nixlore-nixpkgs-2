From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] eks-node-viewer: init at 0.2.0
Date: Tue, 07 Feb 2023 10:16:06 +0000
Message-ID: <210510.rc1098457967@nixpkgs.nixlore.dev>
In-Reply-To: <210510.rc1084670014@nixpkgs.nixlore.dev>
References: <210510@nixpkgs.nixlore.dev> <210510.rc1084670014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210510#discussion_r1098457967
X-GitHub-Login: ivankovnatsky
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

Ah, got it, let me watch the repo if they add a tag for some initial release. Or nudge them.

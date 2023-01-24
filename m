From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] eks-node-viewer: init at 0.2.0
Date: Tue, 24 Jan 2023 07:30:41 +0000
Message-ID: <210510.rc1084891026@nixpkgs.nixlore.dev>
In-Reply-To: <210510.patch.d52fbe60ff18@nixpkgs.nixlore.dev>
References: <210510@nixpkgs.nixlore.dev> <210510.patch.d52fbe60ff18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210510#discussion_r1084891026
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/eks-node-viewer/default.nix b/pkgs/applications/networking/cluster/eks-node-viewer/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256-fuZIPRZdG7jbyMbnk6ocHL8LNEfNQtc2R361QMFTswQ";
> +
> +  meta = with lib; {
> +    description = "Tool to visualize dynamic node usage within a cluster";
> +    homepage = "https://github.com/awslabs/eks-node-viewer";
> +    changelog = "https://github.com/awslabs/eks-node-viewer/releases/tag/${version}";

Will remove a changelog entry, since they don't have releases yet.

```suggestion
```

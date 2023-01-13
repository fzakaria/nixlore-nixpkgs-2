From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] eks-node-viewer: init at 0.2.0
Date: Fri, 13 Jan 2023 16:06:01 +0000
Message-ID: <210510.rc1069637642@nixpkgs.nixlore.dev>
In-Reply-To: <210510.patch.d52fbe60ff18@nixpkgs.nixlore.dev>
References: <210510@nixpkgs.nixlore.dev> <210510.patch.d52fbe60ff18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210510#discussion_r1069637642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/eks-node-viewer/default.nix b/pkgs/applications/networking/cluster/eks-node-viewer/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    rev = "${version}";
> +    sha256 = "sha256-+MQMChTNlphldzg05Pbi4HpT4SsI/bhTsC2GZK70dgs";
> +  };
> +
> +  vendorSha256 = "sha256-fuZIPRZdG7jbyMbnk6ocHL8LNEfNQtc2R361QMFTswQ";
> +
> +  meta = with lib; {
> +    description = "EKS Node Viewer";

```suggestion
    description = "Tool to visualize dynamic node usage within a cluster";
```

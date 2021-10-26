From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kumactl: init at 1.3.1
Date: Tue, 26 Oct 2021 21:48:06 +0000
Message-ID: <141858.rc736946851@nixpkgs.nixlore.dev>
In-Reply-To: <141858.patch.892b33f90b95@nixpkgs.nixlore.dev>
References: <141858@nixpkgs.nixlore.dev> <141858.patch.892b33f90b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141858#discussion_r736946851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kumactl/default.nix b/pkgs/applications/networking/cluster/kumactl/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  vendorSha256 = "0r26h4vp11wbl7nk3y7c22p60q7lspy8nr58khxyczdqjk6wrdjp";
> +
> +  subPackages = [ "app/kumactl" ];
> +
> +  ldflags = let
> +    prefix = "${home}/pkg/version";

```suggestion
    prefix = "github.com/kumahq/kuma/pkg/version";
```

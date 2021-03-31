From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kuttl: init at version 0.9.0
Date: Wed, 31 Mar 2021 19:21:43 +0000
Message-ID: <118113.rc605159994@nixpkgs.nixlore.dev>
In-Reply-To: <118113.patch.2d3b93f4ee5b@nixpkgs.nixlore.dev>
References: <118113@nixpkgs.nixlore.dev> <118113.patch.2d3b93f4ee5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118113#discussion_r605159994
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kuttl/default.nix b/pkgs/applications/networking/cluster/kuttl/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256:1shra42ifa2knxp58fj5hn074jg89f3nqdqk4rqbp3ybir84ahsd";
> +  
> +  subPackages = [ "cmd/kubectl-kuttl" ]; 
> +  
> +  buildFlagsArray = ''
> +    -ldflags=-s -w

```suggestion
    -ldflags=-s -w
```

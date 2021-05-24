From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] containerd: 1.5.1 -> 1.5.2, use buildGoModule
Date: Mon, 24 May 2021 11:28:42 +0000
Message-ID: <123741.rc637878268@nixpkgs.nixlore.dev>
In-Reply-To: <123741.patch.93894a0e2ced@nixpkgs.nixlore.dev>
References: <123741@nixpkgs.nixlore.dev> <123741.patch.93894a0e2ced@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123741#discussion_r637878268
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/containerd/default.nix b/pkgs/applications/virtualization/containerd/default.nix
> @@ -1,38 +1,38 @@
> [...]
> -    sha256 = "sha256-1u+H/gJaQhltf/pq7uaAPEUlQ5R6ZByall2neNkon8s=";
> +    sha256 = "sha256-RDLAmPBjDHCx9al+gstUTrvKc/L0vAm8IEd/mvX5Als=";
>    };
>  
> -  goPackagePath = "github.com/containerd/containerd";
> -  outputs = [ "out" "man" ];
> +  vendorSha256 = "sha256-f+53pRifaYXjUxrN3YVg8JHGbIUsqZSehPxGTSxS6/s=";
> +  deleteVendor = true;

This builds for for me with `null`? 

```suggestion
  vendorSha256 = null;
```

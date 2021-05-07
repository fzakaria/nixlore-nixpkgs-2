From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fioctl: 0.15 -> 0.16
Date: Fri, 07 May 2021 15:09:11 +0000
Message-ID: <121971.rc628288657@nixpkgs.nixlore.dev>
In-Reply-To: <121971.patch.8e1c42f74d33@nixpkgs.nixlore.dev>
References: <121971@nixpkgs.nixlore.dev> <121971.patch.8e1c42f74d33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121971#discussion_r628288657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/fioctl/default.nix b/pkgs/tools/admin/fioctl/default.nix
> @@ -2,16 +2,16 @@
> [...]
>      repo = "fioctl";
>      rev = "v${version}";
> -    sha256 = "0gmh32h9j6wpkdxxg7vj158lsaxq30x7hjsc9gwpip3bff278hw4";
> +    sha256 = "sha256:1mm62piih7x2886wpgqd8ks22vpmrjgxs4alskiqz61bgshks9vw";
>    };
>  
> -  vendorSha256 = "170z5a1iwwcpz890nficqnz7rr7yzdxr5jx9pa7s31z17lr8kbz9";
> +  vendorSha256 = "sha256:170z5a1iwwcpz890nficqnz7rr7yzdxr5jx9pa7s31z17lr8kbz9";

```suggestion
  vendorSha256 = "170z5a1iwwcpz890nficqnz7rr7yzdxr5jx9pa7s31z17lr8kbz9";
```

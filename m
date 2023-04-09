From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-gadget: 0.14.0 -> 0.15.0
Date: Sun, 09 Apr 2023 02:01:50 +0000
Message-ID: <224819.rc1161180400@nixpkgs.nixlore.dev>
In-Reply-To: <224819.patch.19fa9ffa1c53@nixpkgs.nixlore.dev>
References: <224819@nixpkgs.nixlore.dev> <224819.patch.19fa9ffa1c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224819#discussion_r1161180400
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl-gadget/default.nix b/pkgs/applications/networking/cluster/kubectl-gadget/default.nix
> @@ -2,21 +2,26 @@
> [...]
>  
> -  vendorHash = "sha256-Kj8gP5393++nPeX38TX6duB9OO/ql7hpRA5gTTtTl+M=";
> +  vendorHash = "sha256-Y76Y3KR80dCx8+f6M0h5J6glGQGhXYE2KQM4jdJcDEM=";
>  
>    CGO_ENABLED = 0;
>  
>    ldflags = [
>      "-X main.version=v${version}"

```suggestion
    "-s" "-w"
    "-X main.version=v${version}"
```

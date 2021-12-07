From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 4.4.0 -> 4.4.1
Date: Tue, 07 Dec 2021 10:18:31 +0000
Message-ID: <149311.rc763844613@nixpkgs.nixlore.dev>
In-Reply-To: <149311.patch.d2007e001f71@nixpkgs.nixlore.dev>
References: <149311@nixpkgs.nixlore.dev> <149311.patch.d2007e001f71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149311#discussion_r763844613
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildGoModule rec {
>    pname = "kustomize";
> -  version = "4.4.0";
> +  version = "4.4.1";
>    # rev is the commit of the tag, mainly for kustomize version command output
>    rev = "9e8e7a7fe99ec9fbf801463e8607928322fc5245";

https://github.com/kubernetes-sigs/kustomize/releases/tag/kustomize%2Fv4.4.1

```suggestion
  rev = "b2d65ddc98e09187a8e38adc27c30bab078c1dbf";
```

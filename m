From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 4.5.3 -> 4.5.4
Date: Tue, 05 Apr 2022 15:43:33 +0000
Message-ID: <167257.rc842953489@nixpkgs.nixlore.dev>
In-Reply-To: <167257.patch.1d26e3984daf@nixpkgs.nixlore.dev>
References: <167257@nixpkgs.nixlore.dev> <167257.patch.1d26e3984daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167257#discussion_r842953489
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildGoModule rec {
>    pname = "kustomize";
> -  version = "4.5.3";
> +  version = "4.5.4";
>    # rev is the commit of the tag, mainly for kustomize version command output
>    rev = "b2d65ddc98e09187a8e38adc27c30bab078c1dbf";

```suggestion
  rev = "cf3a452ddd6f83945d39d582243b8592ec627ae3";
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errcheck: 1.6.0 -> unstable-2022-03-26
Date: Fri, 08 Apr 2022 14:09:35 +0000
Message-ID: <167423.rc846151686@nixpkgs.nixlore.dev>
In-Reply-To: <167423.patch.13dedcf76ee7@nixpkgs.nixlore.dev>
References: <167423@nixpkgs.nixlore.dev> <167423.patch.13dedcf76ee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167423#discussion_r846151686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/errcheck/default.nix b/pkgs/development/tools/errcheck/default.nix
> @@ -2,16 +2,19 @@
> [...]
>  
> -  vendorSha256 = "sha256-rluaBdW+w2zPThELlBwX/6LXDgc2aIk/ucbrsrABpVc=";
> +  vendorSha256 = "sha256-fDugaI9Fh0L27yKSFNXyjYLMMDe6CRgE6kVLiJ3+Kyw=";
> +
> +  subPackages = [ "." ];
>  
>    meta = with lib; {
>      description = "Program for checking for unchecked errors in go programs";

```suggestion
    description = "Checks for unchecked errors in go programs";
```

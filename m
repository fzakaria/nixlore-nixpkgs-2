From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 4.4.0 -> 4.4.1
Date: Tue, 07 Dec 2021 10:20:00 +0000
Message-ID: <149311.rc763845853@nixpkgs.nixlore.dev>
In-Reply-To: <149311.patch.d2007e001f71@nixpkgs.nixlore.dev>
References: <149311@nixpkgs.nixlore.dev> <149311.patch.d2007e001f71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149311#discussion_r763845853
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
> @@ -17,7 +17,7 @@ buildGoModule rec {
>      owner = "kubernetes-sigs";
>      repo = pname;
>      rev = "kustomize/v${version}";
> -    sha256 = "sha256-dHCUuKEUJ4xKMfeR629y/cdM7ZBgP3GxUSKGQYj9Ahg=";
> +    sha256 = "sha256-gq5SrI1f6ctGIL0Arf8HQMfgnlglwWlsn1r27Ug70gs=";
>    };
>  
>    # TODO: Remove once https://github.com/kubernetes-sigs/kustomize/pull/3708 got merged.

This has been merged, shall we re-enable checks?

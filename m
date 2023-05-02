From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize: 4.5.4 -> 5.0.2
Date: Tue, 02 May 2023 08:37:33 +0000
Message-ID: <224075.rc1182251755@nixpkgs.nixlore.dev>
In-Reply-To: <224075.rc1174472147@nixpkgs.nixlore.dev>
References: <224075@nixpkgs.nixlore.dev> <224075.rc1174472147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224075#discussion_r1182251755
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/default.nix b/pkgs/development/tools/kustomize/default.nix
> @@ -15,14 +15,12 @@ buildGoModule rec {
> [...]
>      repo = pname;
>      rev = "kustomize/v${version}";
> -    sha256 = "sha256-7Ode+ONgWJRNSbIpvIjhuT+oVvZgJfByFqS/iSUhcXw=";
> +    hash = "sha256-wVdB9fTLYg7Ma0dRgDt7X7ncN0+04DyT8kp2+/aQ018=";
>    };
>  
>    # avoid finding test and development commands
>    modRoot = "kustomize";

I've added your modification and no problems on my side.

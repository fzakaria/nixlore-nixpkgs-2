From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gotemplate init
Date: Fri, 05 May 2023 14:45:10 +0000
Message-ID: <230086.rc1186185293@nixpkgs.nixlore.dev>
In-Reply-To: <230086.rc1186023696@nixpkgs.nixlore.dev>
References: <230086@nixpkgs.nixlore.dev> <230086.rc1186023696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230086#discussion_r1186185293
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gotemplate/default.nix b/pkgs/development/tools/gotemplate/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    hash = "sha256-1jyTZBkt+nN52jgs5XZN22zw33i0yENDc4cW/Y1Lidc=";
> +  };
> +
> +  vendorHash = "sha256-WW7X3rURdvmSjbtRkeLoicsiqxsMED5el+Jl5yYk7hA=";
> +
> +  meta = with lib; {
> +    description = "CLI for go text/template";
> +    changelog = "https://github.com/coveooss/enola/gotemplate/tag/v${version}";

Oh my... thanks.
(I'm squashing the commits)

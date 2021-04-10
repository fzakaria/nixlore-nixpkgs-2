From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/spacecookie: convert into settings-style service module
Date: Sat, 10 Apr 2021 15:19:25 +0000
Message-ID: <107766.rc611057324@nixpkgs.nixlore.dev>
In-Reply-To: <107766.rc611056540@nixpkgs.nixlore.dev>
References: <107766@nixpkgs.nixlore.dev> <107766.rc611056540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107766#discussion_r611057324
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18947,6 +18947,9 @@ in
>  
>    sogo = callPackage ../servers/web-apps/sogo { };
>  
> +  spacecookie =
> +    haskell.lib.justStaticExecutables haskellPackages.spacecookie;

I don't understand why you keep pointing out formatting “issues” on already merged PRs. We have no established formatting guideline in the first place and especially with merged PRs this serves really nothing other than wasting the time of everyone involved.

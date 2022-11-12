From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Elisp updates
Date: Sat, 12 Nov 2022 13:03:27 +0000
Message-ID: <200190.rc1020758715@nixpkgs.nixlore.dev>
In-Reply-To: <200190.patch.c80c7fd5aa6a@nixpkgs.nixlore.dev>
References: <200190@nixpkgs.nixlore.dev> <200190.patch.c80c7fd5aa6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200190#discussion_r1020758715
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16533,8 +16533,6 @@ with pkgs;
>  
>    cadre = callPackage ../development/tools/cadre { };
>  
> -  cask = callPackage ../development/tools/cask { };

Why remove the top level attribute? This would at least need a changelog entry, but does it even make sense?

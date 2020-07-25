From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SL1ToPhoton: init at 0.1.3
Date: Sat, 25 Jul 2020 03:28:24 +0000
Message-ID: <93792.rc460358270@nixpkgs.nixlore.dev>
In-Reply-To: <93792.rc460342730@nixpkgs.nixlore.dev>
References: <93792@nixpkgs.nixlore.dev> <93792.rc460342730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93792#discussion_r460358270
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3060,6 +3060,9 @@ in
>  
>    doom-bcc = callPackage ../games/zdoom/bcc-git.nix { };
>  
> +  # syntax warnings on 3.8

Most users will never see those warnings. If it works/pass tests with Python 3.8 it's better to have it support more rather than less Python versions, no?

To be clear, what I mean is that the vast majority of users will get this from cache, and not build it themselves, and so issuing warnings during build doesn't really do anything to their UX.

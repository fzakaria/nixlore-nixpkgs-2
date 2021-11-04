From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-emoji: fix stale source hash
Date: Thu, 04 Nov 2021 15:11:36 +0000
Message-ID: <144617.rc742933850@nixpkgs.nixlore.dev>
In-Reply-To: <144617.patch.e3c081571993@nixpkgs.nixlore.dev>
References: <144617@nixpkgs.nixlore.dev> <144617.patch.e3c081571993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144617#discussion_r742933850
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/noto-fonts/default.nix b/pkgs/data/fonts/noto-fonts/default.nix
> @@ -121,9 +121,14 @@ in
> [...]
>        repo = "noto-emoji";
>        rev = "v${version}";
> -      sha256 = "0dy7px7wfl6bqkfzz82jm4gvbjp338ddsx0mwfl6m7z48l7ng4v6";
> +      sha256 = "1d6zzk0ii43iqfnjbldwp8sasyx99lbjp1nfgqjla7ixld6yp98l";
>      };
>  
> +    makeFlags = [
> +      # TODO(@sternenseemann): remove if afdko is new enough to know about Unicode 14.0

Do you know what versions of afdko do know about Unicode 14.0? I had a look through NEWS.md but didn't find anything

https://github.com/adobe-type-tools/afdko/blob/develop/NEWS.md

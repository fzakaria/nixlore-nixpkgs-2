From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: 2.6.2.2 -> 2.6.3
Date: Sun, 12 Feb 2023 17:59:54 +0000
Message-ID: <213896.rc1103848515@nixpkgs.nixlore.dev>
In-Reply-To: <213896.rc1103795481@nixpkgs.nixlore.dev>
References: <213896@nixpkgs.nixlore.dev> <213896.rc1103795481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213896#discussion_r1103848515
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/agda-categories/default.nix b/pkgs/development/libraries/agda/agda-categories/default.nix
> @@ -12,10 +12,10 @@ mkDerivation rec {
> [...]
>  
>    # Remove this once new version of agda-categories is released which
> -  # directly references standard-library-1.7.1
> +  # directly references standard-library-1.7.2
>    postPatch = ''
>      substituteInPlace agda-categories.agda-lib \
> -      --replace 'standard-library-1.7' 'standard-library-1.7.1'
> +      --replace 'standard-library-1.7' 'standard-library-1.7.2'

Good idea! In the imminent rebase and force-push, I include your sed suggestion.

I am not entirely sure what you mean by the comment on Everything.agda. Currently we don't do anything ourselves regarding Everything.agda and everything seems fine :-)

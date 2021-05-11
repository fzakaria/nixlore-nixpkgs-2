From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Tue, 11 May 2021 20:38:28 +0000
Message-ID: <116365.rc630524441@nixpkgs.nixlore.dev>
In-Reply-To: <116365.rc623369948@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev> <116365.rc623369948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#discussion_r630524441
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/singular/default.nix b/pkgs/applications/science/math/singular/default.nix
> @@ -1,57 +1,96 @@
> [...]
> +    # export-ignore" and "/doc/ export-ignore" so some directories are
> +    # not included in the tarball downloaded by fetchzip. setting
> +    # fetchSubmodules works around this by using fetchgit instead of
> +    # fetchzip.
> +    fetchSubmodules = true;
>    };
>  
> +  patches = [

Sounds good. Feel free to mention me or link this conversation if you request access to the community build box. We have only interacted in a few GitHub PRs so far, but those interactions were all positive. You and @omasanori have taken over sage maintenance and I think the nixpkgs community is lucky to have you. Establishing trust over the internet is hard, but maybe this helps a bit. Thanks!

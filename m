From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unstable-updater.nix now understands a branch argument
Date: Fri, 16 Apr 2021 13:18:49 +0000
Message-ID: <119610.rc614831104@nixpkgs.nixlore.dev>
In-Reply-To: <119610.rc614814009@nixpkgs.nixlore.dev>
References: <119610@nixpkgs.nixlore.dev> <119610.rc614814009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119610#discussion_r614831104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
> @@ -8,6 +9,7 @@
>  # This is an updater for unstable packages that should always use the latest
>  # commit.
>  { url ? null # The git url, if empty it will be set to src.url
> +, branch ? null

No, it isn't. The default branch is determined by the remote server. If the default branch on GitHub is develop it will work with the current code and would need to be specified when changing the default to master.

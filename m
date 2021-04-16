From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unstable-updater.nix now understands a branch argument
Date: Fri, 16 Apr 2021 12:58:27 +0000
Message-ID: <119610.rc614817015@nixpkgs.nixlore.dev>
In-Reply-To: <119610.rc614814009@nixpkgs.nixlore.dev>
References: <119610@nixpkgs.nixlore.dev> <119610.rc614814009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119610#discussion_r614817015
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
> @@ -8,6 +9,7 @@
>  # This is an updater for unstable packages that should always use the latest
>  # commit.
>  { url ? null # The git url, if empty it will be set to src.url
> +, branch ? null

More and more repos choose a different default branch name.

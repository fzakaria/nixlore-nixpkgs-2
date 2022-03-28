From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: remove gcc references
Date: Mon, 28 Mar 2022 20:24:57 +0000
Message-ID: <155235.rc836818772@nixpkgs.nixlore.dev>
In-Reply-To: <155235.rc789233781@nixpkgs.nixlore.dev>
References: <155235@nixpkgs.nixlore.dev> <155235.rc789233781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155235#discussion_r836818772
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/keytar/default.nix b/pkgs/applications/networking/instant-messengers/element/keytar/default.nix
> @@ -1,10 +1,25 @@
> [...]
> +, pkg-config
> +, libsecret
> +, xcbuild
> +, Security
> +, AppKit
> +, fetchYarnDeps
> +, removeReferencesTo
> +}:

Thanks, I've undone that.

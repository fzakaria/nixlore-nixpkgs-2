From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: remove gcc references
Date: Thu, 20 Jan 2022 23:41:10 +0000
Message-ID: <155235.rc789233781@nixpkgs.nixlore.dev>
In-Reply-To: <155235.patch.de43cdd355e2@nixpkgs.nixlore.dev>
References: <155235@nixpkgs.nixlore.dev> <155235.patch.de43cdd355e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155235#discussion_r789233781
X-GitHub-Login: Ma27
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

This doesn't seem related to the change. *If* we do this formatting, we should at least do it in a second commit.

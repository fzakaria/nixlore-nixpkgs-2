From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poke: init at 1.0
Date: Sun, 28 Feb 2021 01:08:56 +0000
Message-ID: <114523.rc584213344@nixpkgs.nixlore.dev>
In-Reply-To: <114523.rc584150179@nixpkgs.nixlore.dev>
References: <114523@nixpkgs.nixlore.dev> <114523.rc584150179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114523#discussion_r584213344
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +# Required runtime libraries
> +, boehmgc
> +, readline
> +
> +# Optional runtime libraries
> +# TODO: Enable guiSupport by default once it's more than just a stub
> +# TODO: Add nbdSupport, requires packaging libndb

This seems like more of a personal preference. I would prefer to keep the `TODO` comments inline with the feature flags, but it's not that big of a deal to me, so I'll move them.

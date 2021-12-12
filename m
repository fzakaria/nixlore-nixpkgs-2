From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emacsPackages.tree-sitter: fix grammar/native executor
Date: Sun, 12 Dec 2021 03:43:48 +0000
Message-ID: <150239.rc767218958@nixpkgs.nixlore.dev>
In-Reply-To: <150239.r829581540@nixpkgs.nixlore.dev>
References: <150239@nixpkgs.nixlore.dev> <150239.r829581540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150239#discussion_r767218958
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
> @@ -106852,35 +106852,6 @@
>     "sha256": "1dfmlmmf13qzzfpmpc6lgwjhz8hnz5ys2fw4w3rrz6swfaa2vr53"
>    }
>   },
> - {

It looks like this is manually removed. You shouldn't manually remove anything since this file is auto-generated and it will be re-added on the next run.

The manually packaged derivations take precedence over the auto-generated ones anyway so this is essentially a no-op.

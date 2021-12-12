From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Make coding conventions use pname/version
Date: Sun, 12 Dec 2021 03:20:22 +0000
Message-ID: <149667.rc767217502@nixpkgs.nixlore.dev>
In-Reply-To: <149667.patch.01ec4349f201@nixpkgs.nixlore.dev>
References: <149667@nixpkgs.nixlore.dev> <149667.patch.01ec4349f201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149667#discussion_r767217502
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -214,15 +214,15 @@ Most of the time, these are the same. For instance, the package `e2fsprogs` has
>  
>  There are a few naming guidelines:
>  
> -- The `name` attribute _should_ be identical to the upstream package name.
> +- The `pname` attribute _should_ be identical to the upstream package name.
>  
> -- The `name` attribute _must not_ contain uppercase letters — e.g., `"mplayer-1.0rc2"` instead of `"MPlayer-1.0rc2"`.
> +- The `pname` and the `version` attribute _must not_ contain uppercase letters — e.g., `"mplayer" instead of `"MPlayer"`.

Well, we have at least SDL as a notable exception.

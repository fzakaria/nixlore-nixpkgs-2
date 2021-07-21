From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openrazer: Change plugdev group to openrazer
Date: Wed, 21 Jul 2021 09:35:29 +0000
Message-ID: <130625.rc673817995@nixpkgs.nixlore.dev>
In-Reply-To: <130625.patch.465c9269dd6a@nixpkgs.nixlore.dev>
References: <130625@nixpkgs.nixlore.dev> <130625.patch.465c9269dd6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130625#discussion_r673817995
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -135,6 +135,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The `isabelle` package has been upgraded from 2020 to 2021
>  
> +- The `openrazer` and `openrazer-daemon` packages as well as the `hardware.openrazer` module now require users to be members of the `openrazer` group instead of `plugdev`. With this change, users no longer need be granted the entire set of `plugdev` group permissions, which can include permissions other than those required by `openrazer`. This can be desirable from a security point of view.

```suggestion
- The `openrazer` and `openrazer-daemon` packages as well as the `hardware.openrazer` module now require users to be members of the `openrazer` group instead of `plugdev`. With this change, users no longer need be granted the entire set of `plugdev` group permissions, which can include permissions other than those required by `openrazer`. This is desirable from a security point of view.
```

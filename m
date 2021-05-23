From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doc: add md-to-db.sh, convert some sections to CommonMark, add 21.11 release notes stub
Date: Sun, 23 May 2021 01:59:17 +0000
Message-ID: <107444.rc637473614@nixpkgs.nixlore.dev>
In-Reply-To: <107444.patch.f24fd87109da@nixpkgs.nixlore.dev>
References: <107444@nixpkgs.nixlore.dev> <107444.patch.f24fd87109da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107444#discussion_r637473614
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/nixos-manual.yml b/.github/workflows/nixos-manual.yml
> @@ -0,0 +1,20 @@
> +name: NixOS manual checks
> +
> +on:
> +  pull_request:

Just an FYI as actions have changed since the PR was opened: this won't run automatically for first time contributors so it's possible that the docs could drift out of sync.

https://github.blog/2021-04-22-github-actions-update-helping-maintainers-combat-bad-actors/

Would need to do the same as we did in https://github.com/NixOS/nixpkgs/commit/5ba2e4e9c65d32ea3d7def475655227a3835d2dc (`pull_request_target`, `permissions:`, and the PR merge ref) to make it run unconditionally.

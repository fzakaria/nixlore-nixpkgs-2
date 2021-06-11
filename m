From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Fri, 11 Jun 2021 16:43:29 +0000
Message-ID: <113661.rc650128765@nixpkgs.nixlore.dev>
In-Reply-To: <113661.rc649889838@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev> <113661.rc649889838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#discussion_r650128765
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/preds.nix b/lib/preds.nix
> @@ -0,0 +1,17 @@
> +{ lib }:
> +with lib; {

I think I will rename `preds.true` to `preds.any` and `preds.false` to `preds.none` to make the problematic example of @edolstra `["8.13" preds.true]` read `["8.13" preds.any]` instead, which looks more readable IMO.

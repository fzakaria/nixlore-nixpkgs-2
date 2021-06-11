From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Fri, 11 Jun 2021 11:02:58 +0000
Message-ID: <113661.rc649889838@nixpkgs.nixlore.dev>
In-Reply-To: <113661.patch.5a01a2019d00@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev> <113661.patch.5a01a2019d00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#discussion_r649889838
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/preds.nix b/lib/preds.nix
> @@ -0,0 +1,17 @@
> +{ lib }:
> +with lib; {

Document these individually, so `nixdoc` can pick them up properly.

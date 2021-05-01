From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adoptopenjdk: set CLASSPATH
Date: Sat, 01 May 2021 17:52:38 +0000
Message-ID: <106737.r649805670@nixpkgs.nixlore.dev>
In-Reply-To: <106737@nixpkgs.nixlore.dev>
References: <106737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106737#pullrequestreview-649805670
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks good.

Tested with `nix-shell -p adoptopenjdk-bin macse -I nixpkgs=... --run "export | grep CLASSP"` that this indeed has the desired effect.

This branch is conflicting with the staging branch, though, so it'll need a rebase. After that LGTM.

Reviewed-by: raboof <raboof@users.noreply.github.com>

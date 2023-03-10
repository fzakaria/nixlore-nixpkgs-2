From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pufferpanel: 2.2.0 -> v2.6.6
Date: Fri, 10 Mar 2023 01:05:50 +0000
Message-ID: <220407.rc1131825490@nixpkgs.nixlore.dev>
In-Reply-To: <220407.patch.a8aaf1d04f0e@nixpkgs.nixlore.dev>
References: <220407@nixpkgs.nixlore.dev> <220407.patch.a8aaf1d04f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220407#discussion_r1131825490
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pufferpanel/disable-group-checks.patch b/pkgs/servers/pufferpanel/disable-group-checks.patch
> @@ -0,0 +1,40 @@
> [...]
> +index d4a27aaf..d633694b 100644
> +--- a/cmd/user.go
> ++++ b/cmd/user.go
> +@@ -17,7 +17,6 @@ import (
> + 	"errors"
> + 	"fmt"
> + 	"github.com/AlecAivazis/survey/v2"
> +-	"github.com/pufferpanel/pufferpanel/v2"

This is worse for merge conflicts with future updates in case they start using this import elsewhere.

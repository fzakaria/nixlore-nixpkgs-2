From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Tue, 16 Feb 2021 19:03:11 +0000
Message-ID: <112095.c780052467@nixpkgs.nixlore.dev>
In-Reply-To: <112095@nixpkgs.nixlore.dev>
References: <112095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112095#issuecomment-780052467
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm unable to run any nixos tests
> 
> ```
> patching script interpreter paths in /nix/store/9c26s6vgrgb5cj37dlkzrmciqrb1yqpw-busybox-1.32.1/default.script
> /nix/store/9c26s6vgrgb5cj37dlkzrmciqrb1yqpw-busybox-1.32.1/default.script: interpreter directive changed from "#!/bin/sh" to "/nix/store/9c26s6vgrgb5cj37dlkzrmciqrb1yqpw-busybox-1.32.1/bin/sh"
> stat: unrecognized option '--printf'
> BusyBox v1.32.1 () multi-call binary.
> ```

@mweinelt  Could it be this: https://github.com/NixOS/nixpkgs/blob/staging-next/pkgs/build-support/setup-hooks/patch-shebangs.sh#L97 ?

https://github.com/NixOS/nixpkgs/commit/2bd3aa4bc265d34b8ab18e917261b0dc24c5076d

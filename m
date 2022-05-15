From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.adv_cmds: darwin.adv_cmds
Date: Sun, 15 May 2022 13:27:16 +0000
Message-ID: <103172.c1126942453@nixpkgs.nixlore.dev>
In-Reply-To: <103172@nixpkgs.nixlore.dev>
References: <103172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103172#issuecomment-1126942453
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this while running a nixpkgs-review:
```
6 warnings generated.
/private/tmp/nix-build-adv_cmds-119.drv-0/adv_cmds-119
/private/tmp/nix-build-adv_cmds-119.drv-0/adv_cmds-119/mklocale /private/tmp/nix-build-adv_cmds-119.drv-0/adv_cmds-119
/private/tmp/nix-build-adv_cmds-119.drv-0/adv_cmds-119
bsdmake: setrlimit: Invalid argument
error: builder for '/nix/store/s3lf3ixxsr9cw7zqbimdngrax8papccp-adv_cmds-119.drv' failed with exit code 2
```

Only the "boot" version of adv_cmds is affected

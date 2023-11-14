From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: generalize wrapper
Date: Tue, 14 Nov 2023 10:50:51 +0000
Message-ID: <259158.c1809974089@nixpkgs.nixlore.dev>
In-Reply-To: <259158@nixpkgs.nixlore.dev>
References: <259158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259158#issuecomment-1809974089
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wait, I should fix that test failure first...

```
Couldn't find provided session name, sway-unwrapped-1.8.1.desktop, in session package sway-unwrapped-1.8.1-1.8.1:
  /nix/store/v5775a2wqgmfd88hjz165j8yg6lds6yk-sway-unwrapped-1.8.1-1.8.1
error: builder for '/nix/store/dgyjzv1s38lmhdl2k06a11la4ddga1yx-desktops.drv' failed with exit code 1;
       last 2 log lines:
       > Couldn't find provided session name, sway-unwrapped-1.8.1.desktop, in session package sway-unwrapped-1.8.1-1.8.1:
       >   /nix/store/v5775a2wqgmfd88hjz165j8yg6lds6yk-sway-unwrapped-1.8.1-1.8.1
       For full logs, run 'nix log /nix/store/dgyjzv1s38lmhdl2k06a11la4ddga1yx-desktops.drv'.
```

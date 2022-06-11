From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libva-minimal-1.8.3: build failure
Date: Sat, 11 Jun 2022 13:19:13 +0000
Message-ID: <176673.c1152927067@nixpkgs.nixlore.dev>
In-Reply-To: <176673@nixpkgs.nixlore.dev>
References: <176673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176673#issuecomment-1152927067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually got another idea. Please run the following command and compare the sandbox paths to mine:

```ShellSession
$ nix show-config | grep sandbox-paths
sandbox-paths = /bin/sh=/nix/store/kas8m76rr10h78hfl3yk66akdi08bkf9-busybox-static-x86_64-unknown-linux-musl-1.35.0/bin/busybox
```

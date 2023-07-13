From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test.cross.mbuffer: init
Date: Thu, 13 Jul 2023 11:06:56 +0000
Message-ID: <243248.c1634049860@nixpkgs.nixlore.dev>
In-Reply-To: <243248@nixpkgs.nixlore.dev>
References: <243248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243248#issuecomment-1634049860
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excellent!

```
       > mbuffer: warning: ignoring config file '/nix/store/gyg6zqfnx4250nkshaxsnp4x73hciwxa-mbuffer-aarch64-unknown-linux-gnu-20230301/etc/mbuffer.rc' from different user
       > hello
       >
       > qemu: uncaught target signal 5 (Trace/breakpoint trap) - core dumped
       > /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 1:     5 Done                    echo hello
       >          6 Trace/breakpoint trap   (core dumped) | /nix/store/g7qkr86y3109882hnpj11gl2hj64y6kn-qemu-8.0.2/bin/qemu-aarch64 /nix/store/gyg6zqfnx4250nkshaxsnp4x73hciwxa-mbuffer-aarch64-unknown-linux-gnu-20230301/bin/mbuffer
       For full logs, run 'nix log /nix/store/h1a2y55zgnfdc0lvmvyl3359jajz5f85-test-mbuffer.drv'.
```

This reproduces the failure observed in #213453.

Now I can fix it, and know that it will *stay* fixed.

From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix compilation against `<bpf/btf.h>` on pre-5.13 kernels (including bpftrace)
Date: Fri, 08 Oct 2021 07:54:06 +0000
Message-ID: <140930.c938426219@nixpkgs.nixlore.dev>
In-Reply-To: <140930@nixpkgs.nixlore.dev>
References: <140930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140930#issuecomment-938426219
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And back in business:

```
nix-repl> :b pkgs.linuxPackages_zen.bpftrace

this derivation produced the following outputs:
  man -> /nix/store/7k3caak5hwqk5czd5n1axakc22ch9whz-bpftrace-0.13.0-man
  out -> /nix/store/id7xd3jga8j5vsyrfz2y93k4f0zgfzr8-bpftrace-0.13.0
```

Thanks!

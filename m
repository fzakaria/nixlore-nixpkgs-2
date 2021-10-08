From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix compilation against `<bpf/btf.h>` on pre-5.13 kernels (including bpftrace)
Date: Fri, 08 Oct 2021 08:43:46 +0000
Message-ID: <140930.c938459223@nixpkgs.nixlore.dev>
In-Reply-To: <140930@nixpkgs.nixlore.dev>
References: <140930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140930#issuecomment-938459223
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure this is needed? Since the user-facing linux headers are backwards-compatible, our global linuxHeaders is at 5.14.

I started debugging this while they were still at 5.12 (5.14 only hit -unstable [a day ago](https://hydra.nixos.org/build/155252133), and I wouldn't have seen them until after the weekend had you not drawn my attention to it, since I tend to only update my nixpkgs pin weekly), so this was still relevant while I was working on it. If I'd known this was on the way I'd have probably just waited instead >.>

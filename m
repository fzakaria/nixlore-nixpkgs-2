From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang won't build for bpf target
Date: Tue, 07 Jun 2022 16:04:24 +0000
Message-ID: <176128.c1148869063@nixpkgs.nixlore.dev>
In-Reply-To: <176128@nixpkgs.nixlore.dev>
References: <176128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176128#issuecomment-1148869063
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would allow me to remove this abomination rocket
> 
> [https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/security/tracee/default.nix#L14-L24](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/security/tracee/default.nix?rgh-link-date=2022-06-07T07%3A31%3A00Z#L14-L24)

:nod:
 
> I can't weigh in on the possible downsides though

So far I haven't found any, no package in nixpkgs explicitly sets `-target`and would suddenly be using a target that was being silently ignored before. clang continues to work otherwise.

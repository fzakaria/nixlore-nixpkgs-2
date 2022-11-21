From: "vgvassilev" <vgvassilev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cling: update to 0.9
Date: Mon, 21 Nov 2022 22:56:23 +0000
Message-ID: <202114.c1322766027@nixpkgs.nixlore.dev>
In-Reply-To: <202114@nixpkgs.nixlore.dev>
References: <202114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202114#issuecomment-1322766027
X-GitHub-Login: vgvassilev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can you attach the result of cmake --trace-expand ...?
> 
> Here you go: https://gist.github.com/thomasjm/5fc4d0c562fe04ac7c242e3d0d723ce7

Looks like we have deliberately avoided that problem https://github.com/root-project/root/blob/323c21416cea9a64080698c23a7e2f6f6d1808bf/interpreter/CMakeLists.txt#L450-L454 in https://github.com/root-project/root/commit/0cddef5d3562a89fe254e0036bb7d5ca8a5d34d2

Can you do the same?

> 
> > For ROOT the compilation fails without this one
> 
> 👍 I'll look into that after we get past CMake issues
> 
> > LLVM9 was released broken, we need to pick up a patch from our patches again...
> 
> If later LLVM9 was fixed then Nix likely picked it up already

I doubt it was ever fixed. We realized that when it was too late for patch releasing version 9.

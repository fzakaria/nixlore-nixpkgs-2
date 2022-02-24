From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: set PYTHONPATH before launching command
Date: Thu, 24 Feb 2022 13:22:07 +0000
Message-ID: <146290.c1049855070@nixpkgs.nixlore.dev>
In-Reply-To: <146290@nixpkgs.nixlore.dev>
References: <146290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146290#issuecomment-1049855070
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello,
> 
> this is still open issue and I have same problem like 4 months later. Is there any solution? Just seeking resolution as its too much to solve multiple problems being "fresh" to NIX and python. Checking this: https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/window-managers/qtile
> 
> and see this part inside default.nix
> 
> ```
>  # for `qtile check`, needs `stubtest` and `mypy` commands
>     makeWrapperArgs = [
>       "--suffix PATH : ${lib.makeBinPath [ mypy ]}"
>     ];
> ```
> 
> but I'm not sure how that should be triggered... Any hint ? I can do some testing (not sure I'm qualified or have skills) but I can try...

Hello, please test this pr with the link I sent earlier

@jonringer this needs a rebase

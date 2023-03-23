From: "sents" <sents@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland: Add support for the X Security extension
Date: Thu, 23 Mar 2023 22:00:42 +0000
Message-ID: <222764.c1481970903@nixpkgs.nixlore.dev>
In-Reply-To: <222764@nixpkgs.nixlore.dev>
References: <222764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222764#issuecomment-1481970903
X-GitHub-Login: sents
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 222764` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 4 packages failed to build:
> 
>     * gnomeExtensions.easyScreenCast
> 
>     * python311Packages.qtile-extras
> 
>     * python311Packages.qtile-extras.dist
> 
>     * xmonad_log_applet
I tested the 4 packages that didn't compile without the change and they still fail to build.
So it seems the errors are unrelated to this PR.

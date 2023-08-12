From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam hangs on startup, potentially because of Mesa 23.1.4
Date: Sat, 12 Aug 2023 07:32:36 +0000
Message-ID: <248439.c1675764421@nixpkgs.nixlore.dev>
In-Reply-To: <248439@nixpkgs.nixlore.dev>
References: <248439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248439#issuecomment-1675764421
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But how could

> ```
> $ nix shell nixpkgs#mesa-demos -c glxinfo | rg '(OpenGL version string:|Device:)'
>     Device: llvmpipe (LLVM 15.0.7, 256 bits) (0xffffffff)
> OpenGL version string: 4.5 (Compatibility Profile) Mesa 23.1.4
> $ nix shell nixpkgs#pkgsi686Linux.mesa-demos -c glxinfo | rg '(OpenGL version string:|Device:)'
>     Device: llvmpipe (LLVM 15.0.7, 256 bits) (0xffffffff)
> OpenGL version string: 4.5 (Compatibility Profile) Mesa 23.1.4
> ```

&mdash; https://github.com/NixOS/nixpkgs/issues/248439#issuecomment-1675509492

not be a Mesa issue?

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia_10-bin, julia_16-bin: add x86_64-darwin support
Date: Tue, 18 May 2021 07:23:23 +0000
Message-ID: <123394.c842924232@nixpkgs.nixlore.dev>
In-Reply-To: <123394@nixpkgs.nixlore.dev>
References: <123394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123394#issuecomment-842924232
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon 17 May 2021, Samuel Ainsworth wrote:
> 
> Now that https://github.com/NixOS/nixpkgs/pull/123188 has landed, we have derivations for binary releases of julia versions 1.0.x and 1.6.x on x86_64-linux. It would be nice to expand platform support for these derivations, esp. for x86_64-darwin since that's what I have access to and use frequently.
> 
> I've taken a hacky first stab at this already: https://gist.github.com/samuela/257b66127bceffcc11453a6992a92d3d. Unfortunately, it gets hung up on test failures bc of nix's strict build environment:
> ```
>         From worker startup:    ERROR: IOError: bind: operation not permitted (EPERM)
> ```
> I'm honestly not sure what the fix for this is. Removing the patch here (https://gist.github.com/samuela/257b66127bceffcc11453a6992a92d3d#file-1-6-bin-nix-L29) doesn't make any difference.
> 
> If anyone has any ideas, please do let me know!

Agreed, `x86_64-darwin` support should be a priority. However, I lack the hardware, software, and competence to be of much use. Thus I think what we need is someone that has all those three to step up, devise a patch, and add themselves as a maintainer.

Minor nitpick, this is not a bug. It is an enhancement request.

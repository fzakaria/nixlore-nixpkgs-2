From: "onsails" <onsails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabnine: fix build
Date: Thu, 01 Oct 2020 18:47:52 +0000
Message-ID: <99312.c702328812@nixpkgs.nixlore.dev>
In-Reply-To: <99312@nixpkgs.nixlore.dev>
References: <99312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99312#issuecomment-702328812
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can't modify another derivation, they are read-only
> 
> ```
> error: build of '/nix/store/d3n235cb5shqdj3p5k937mb84fn7pd8k-tabnine-3.1.1.drv' on 'ssh://build' failed: builder for '/nix/store/d3n235cb5shqdj3p5k937mb84fn7pd8k-tabnine-3.1.1.drv' failed with exit code 1
> builder for '/nix/store/d3n235cb5shqdj3p5k937mb84fn7pd8k-tabnine-3.1.1.drv' failed with exit code 1; last 6 log lines:
>   patching sources
>   configuring
>   no configure script, doing nothing
>   installing
>   chmod: changing permissions of '/nix/store/0l29blcimkb75b87r1xqlri6sqba198p-TabNine': Operation not permitted
>   builder for '/nix/store/d3n235cb5shqdj3p5k937mb84fn7pd8k-tabnine-3.1.1.drv' failed with exit code 1
> ```
> 
> please build the package

weird it works for me in both darwin and linux.
and nixpkgs-review also reports succesful build.

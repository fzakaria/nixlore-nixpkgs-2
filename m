From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: options.json.drv (no mistune BaseRenderer)
Date: Mon, 25 Sep 2023 05:20:01 +0000
Message-ID: <256705.c1732934786@nixpkgs.nixlore.dev>
In-Reply-To: <256705@nixpkgs.nixlore.dev>
References: <256705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256705#issuecomment-1732934786
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Had the same issue but found [nix-community/home-manager#4483](https://github.com/nix-community/home-manager/issues/4483) which worked for me.
> 
> Running on:
> 
> ```
>  - system: `"x86_64-linux"`
>  - host os: `Linux 5.15.90.1-microsoft-standard-WSL2, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
>  - multi-user?: `yes`
>  - sandbox: `yes`
>  - version: `nix-env (Nix) 2.18.0`
>  - channels(root): `"nixpkgs"`
>  - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
> ```

Change home-manager to main branched worked for me.

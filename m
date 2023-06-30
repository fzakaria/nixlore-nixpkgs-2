From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.thorlabspm100: init at 1.2.2
Date: Fri, 30 Jun 2023 04:53:21 +0000
Message-ID: <240501.c1614124888@nixpkgs.nixlore.dev>
In-Reply-To: <240501@nixpkgs.nixlore.dev>
References: <240501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240501#issuecomment-1614124888
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: hash mismatch in fixed-output derivation '/nix/store/kxqbqg2jm3dz2qm8i02lf5ikd4jhs5mw-source.drv':
>          specified: sha256-WjX3IicycisncYBSBDOfDFd5RKv11suocTxoWw7WNHk=
>             got:    sha256-X4qEow6u4aE0sbFwZfK3YEso2RS0c9j4iaWJPHaPQV4=
> ```
> 
> My suggestion may have caused a hash mismatch.

How come? How did you get the hash? I used `nix-prefetch-git` and then convert it to SRI as you instructed. I updated the hash already.

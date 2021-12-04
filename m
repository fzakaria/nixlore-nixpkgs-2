From: "kyren" <kyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] Fix shairport-sync module to create and set an explicit group
Date: Sat, 04 Dec 2021 20:11:04 +0000
Message-ID: <148449.c986086160@nixpkgs.nixlore.dev>
In-Reply-To: <148449@nixpkgs.nixlore.dev>
References: <148449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148449#issuecomment-986086160
X-GitHub-Login: kyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally you would backport using `git cherry-pick -x <commit hash>` to add the following to the commit body:
>
> ```
> (cherry picked from commit <commit hash>)
> ```
>
> Random example: [f543cb7](https://github.com/NixOS/nixpkgs/commit/f543cb732912c512a8df300c6ee67df2b8a2fe9a)
>
> If you can add this (even manually) would be great.

Done!

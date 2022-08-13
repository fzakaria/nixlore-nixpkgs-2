From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.jax: 0.3.6 -> 0.3.16
Date: Sat, 13 Aug 2022 14:50:33 +0000
Message-ID: <183051.c1214171631@nixpkgs.nixlore.dev>
In-Reply-To: <183051@nixpkgs.nixlore.dev>
References: <183051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183051#issuecomment-1214171631
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the ofborg build is failing with

```
error: building of '/nix/store/mb0mnbqh2n6lh55krxahirdcqfn06crw-python3.10-jax-0.3.15.drv!out' from .drv file timed out after 3600 seconds
```

Is there a way to increase this timeout?

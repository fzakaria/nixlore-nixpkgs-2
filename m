From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.1.12 -> 2.1.13
Date: Fri, 29 Sep 2023 20:38:47 +0000
Message-ID: <257755.c1741462730@nixpkgs.nixlore.dev>
In-Reply-To: <257755@nixpkgs.nixlore.dev>
References: <257755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257755#issuecomment-1741462730
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! I can confirm that this works, rocking it now. A new AMD GPU on a system with ZFS is now possible 😄
> 
> Had to search a bit for what was needed to run this. For posterity:
> 
> ```
> git clone -b the-pull-request-branch --depth 1 url-of-nixpkgs
> sudo nixos-rebuild -I nixpkgs=/path/to/cloned/nixpkgs switch
> ```

For posterity:
```
sudo nixos-rebuild -I nixpkgs="https://github.com/adamcstephens/nixpkgs/archive/94146957746e894891d3932423449c0d9d7577e0.tar.gz" switch
```

should probably also work ;).

Documentation is in "what is NIX_PATH" ?

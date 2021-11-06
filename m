From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-aggregator: 1.8.1 -> 2.10, fix build
Date: Sat, 06 Nov 2021 04:38:00 +0000
Message-ID: <144808.c962393439@nixpkgs.nixlore.dev>
In-Reply-To: <144808@nixpkgs.nixlore.dev>
References: <144808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144808#issuecomment-962393439
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I apply your patch, and add the two tests to `disabledTests` building fails with this:
> 
> ```
> > nix build .#git-aggregator --rebuild
> warning: Git tree '/home/nix/dotnix/nixpkgs' is dirty
> error: some outputs of '/nix/store/49cnawf3x058zaqprcag8vwdbhbs2pnc-git-aggregator-2.1.0.drv' are not valid, so checking is not possible
> ```

Can you post the diff on how you disabled the tests?

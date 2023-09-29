From: "victorklos" <victorklos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.1.12 -> 2.1.13
Date: Fri, 29 Sep 2023 20:31:53 +0000
Message-ID: <257755.c1741456088@nixpkgs.nixlore.dev>
In-Reply-To: <257755@nixpkgs.nixlore.dev>
References: <257755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257755#issuecomment-1741456088
X-GitHub-Login: victorklos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I can confirm that this works, rocking it now. A new AMD GPU on a system with ZFS is now possible :smile: 

Had to search a bit for what was needed to run this. For posterity:

    git clone -b the-pull-request-branch --depth 1 url-of-nixpkgs
    sudo nixos-rebuild -I nixpkgs=/path/to/cloned/nixpkgs switch

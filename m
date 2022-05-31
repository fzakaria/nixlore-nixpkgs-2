From: "nakoo" <nakoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xorg.xorgserver: 1.20.13 -> 21.1.3"
Date: Tue, 31 May 2022 16:48:15 +0000
Message-ID: <174140.c1142378414@nixpkgs.nixlore.dev>
In-Reply-To: <174140@nixpkgs.nixlore.dev>
References: <174140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174140#issuecomment-1142378414
X-GitHub-Login: nakoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's relatively easy to use a different nixpkgs version (for everything), e.g.:
> 
> ```shell
> $ nixos-rebuild -I nixpkgs=https://github.com/nixos/nixpkgs/archive/staging-next.tar.gz switch
> ```

Thanks for your answer. Is there a good way to apply only for the related xserver package? I found it takes a lot of time to build the packages without cache.

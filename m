From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin: fix download URL
Date: Tue, 25 Aug 2020 05:44:32 +0000
Message-ID: <96221.r474150689@nixpkgs.nixlore.dev>
In-Reply-To: <96221@nixpkgs.nixlore.dev>
References: <96221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96221#pullrequestreview-474150689
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have nothing against changing the URL, but the old one seems to work again?

```
$ nix-prefetch-url --unpack https://repo.jellyfin.org/releases/server/portable/stable/combined/jellyfin_10.6.3.tar.gz
unpacking...
[69.7 MiB DL]
path is '/nix/store/zrq7v4mwq6f9flvzj2kp97wy8fqsmavn-jellyfin_10.6.3.tar.gz'
0yyh7x6b707vxdibaj3vwkdl2iaf8dv6kwm8rn277c8nri52hqy7
```

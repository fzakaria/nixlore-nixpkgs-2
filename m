From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: fix build
Date: Fri, 15 Jan 2021 20:30:11 +0000
Message-ID: <109420.c761181675@nixpkgs.nixlore.dev>
In-Reply-To: <109420@nixpkgs.nixlore.dev>
References: <109420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109420#issuecomment-761181675
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same:

```
[pbb@regolith:~/proj/nixpkgs]$ git checkout nixos/master
HEAD is now at 8e4690c0ca9 Merge pull request #109011 from NixOS/haskell-updates

[pbb@regolith:~/proj/nixpkgs]$ nix-build -A dockerTools.tarsum
/nix/store/af35q3bmxqx4i8416m5rnzbark13vbi8-tarsum

[pbb@regolith:~/proj/nixpkgs]$ nix-build -A dockerTools
/nix/store/yfz0j967i56253zbcmkk6qjzk2gqq132-bin-sh
/nix/store/6vyz7dcdczp2l5xhc11iv1h0s1imb5si-fake-nss
/nix/store/af35q3bmxqx4i8416m5rnzbark13vbi8-tarsum

[pbb@regolith:~/proj/nixpkgs]$
```

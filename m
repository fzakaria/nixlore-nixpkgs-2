From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] haskellPackages: update stackage and hackage
Date: Thu, 29 Dec 2022 18:14:45 +0000
Message-ID: <208126.c1367503629@nixpkgs.nixlore.dev>
In-Reply-To: <208126@nixpkgs.nixlore.dev>
References: <208126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208126#issuecomment-1367503629
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn looks like hls has updated

```
error: assertion '((super).haskell-language-server.version == "1.8.0.0")' failed

       at /nix/store/bsc1q73zkqzjqpq3aiksy9wqzq9qrpg7-source/pkgs/development/haskell-modules/configuration-nix.nix:699:32:
       
```

Should 52962fa0a8cc7b8d34b8870047444d9459c7ce05 be reverted or modified?

From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] master_me: init at 1.2.0
Date: Mon, 05 Jun 2023 15:51:39 +0000
Message-ID: <226373.c1577054983@nixpkgs.nixlore.dev>
In-Reply-To: <226373@nixpkgs.nixlore.dev>
References: <226373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226373#issuecomment-1577054983
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you do a wrong force push by accident? It seems like you reverted somet things again.

I found only one force push on this page, from [2023-05-31](https://github.com/NixOS/nixpkgs/compare/4fa6d38034b9f3cbe660b6299adce9e38cdf4445..f2e8dc601840813c67040ac1639e0622c7c5099b).

I'm not sure where I can find the commit that has 
```nix
broken = stdenv.isDarwin; # error: no type or protocol named 'NSPasteboardType'
```

Does it contain any other changes I should re-apply?

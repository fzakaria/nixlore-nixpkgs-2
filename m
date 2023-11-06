From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome does not start up after updating nixpkgs to e6ab469 (2023-07-29)
Date: Mon, 06 Nov 2023 21:45:37 +0000
Message-ID: <246461.c1796608187@nixpkgs.nixlore.dev>
In-Reply-To: <246461@nixpkgs.nixlore.dev>
References: <246461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246461#issuecomment-1796608187
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjau It is likely not related to this issue. 

You can supply `user_rules` as list of strings, e.g.
```nix
            user_rules = [
                "@@||domain.tld^$important"
            ];
```

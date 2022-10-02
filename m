From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support merging/overriding for unspecified attr-set options within freeformTypes (for e.g. `nixpkgs.config`)
Date: Sun, 02 Oct 2022 15:09:10 +0000
Message-ID: <194056.c1264665524@nixpkgs.nixlore.dev>
In-Reply-To: <194056@nixpkgs.nixlore.dev>
References: <194056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194056#issuecomment-1264665524
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think all you need to make it work is

```
freeformType = types.attrsOf types.anything
```

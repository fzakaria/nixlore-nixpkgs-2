From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vdirsyncer: fix description
Date: Fri, 28 Oct 2022 10:48:40 +0000
Message-ID: <198247.c1294846278@nixpkgs.nixlore.dev>
In-Reply-To: <198247@nixpkgs.nixlore.dev>
References: <198247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198247#issuecomment-1294846278
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, `literalExpression` is for Nix expressions represented as strings. As a silly example:

```
example = 42;
example = literalExpression "40 + 2";
example = literalMD "the number forty-two";
```

(the first one would obviously be preferred here)

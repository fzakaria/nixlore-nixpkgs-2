From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] TEST: reformat all nix files with nixpkgs-fmt
Date: Mon, 17 May 2021 09:34:39 +0000
Message-ID: <121490.c842176086@nixpkgs.nixlore.dev>
In-Reply-To: <121490@nixpkgs.nixlore.dev>
References: <121490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121490#issuecomment-842176086
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Comma at the end of at the beginning is a debate I'd like to avoid here and what's important is that we can have either way as that is a lossless conversion.

@domenkozar 

This would look better IMO:

```nix
{
  foo
  # comments about bar
, bar
}
```

I think it would be valid too? Not sure how feasible or easy though.

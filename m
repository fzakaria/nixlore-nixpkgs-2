From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lndinit: init at 0.1.5-beta
Date: Fri, 06 Oct 2023 18:33:53 +0000
Message-ID: <259404.r1662598566@nixpkgs.nixlore.dev>
In-Reply-To: <259404@nixpkgs.nixlore.dev>
References: <259404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259404#pullrequestreview-1662598566
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

this does produce a binary
```
❯ lndinit
2023-10-06 20:32:14.255 LNDINIT: Config error: Please specify one command of: gen-password, gen-seed, init-wallet, load-secret, store-secret or wait-ready
```

I don't see anything obviously wrong with the code, but I don't know go packaging so /shrug

Reviewed-by: cafkafk <cafkafk@users.noreply.github.com>

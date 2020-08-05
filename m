From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ledger 3.2.1 fails to build on Darwin
Date: Wed, 05 Aug 2020 23:33:21 +0000
Message-ID: <94755.c669597834@nixpkgs.nixlore.dev>
In-Reply-To: <94755@nixpkgs.nixlore.dev>
References: <94755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94755#issuecomment-669597834
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you don't need python. do you mind trying to build it with it off?

```
  ledger.override( { usePython = false; })
```

From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.CompilerLexer: init at 0.23
Date: Sat, 15 Jul 2023 17:05:06 +0000
Message-ID: <243666.c1636827036@nixpkgs.nixlore.dev>
In-Reply-To: <243666@nixpkgs.nixlore.dev>
References: <243666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243666#issuecomment-1636827036
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there!

You can add the three modules in one PR, or separately. But please keep them as individual commits.

Please note that we've moved away from using sha256 hex hashes in perl-packages.nix, instead using SRI hashes. You can covert them using this example:
```
nix-hash --to-sri --type sha256 791892de3ae292af4a94e382f21db1ee88210875031851e6ea82c3410785ef9
```

Ref:
- https://github.com/NixOS/nixpkgs/pull/243667
- https://github.com/NixOS/nixpkgs/pull/243669

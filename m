From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: remove aligned_alloc hack on Darwin
Date: Fri, 14 Apr 2023 22:01:04 +0000
Message-ID: <226089.c1509332535@nixpkgs.nixlore.dev>
In-Reply-To: <226089@nixpkgs.nixlore.dev>
References: <226089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226089#issuecomment-1509332535
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Really? `aligned_alloc` isn't available on macOS 10.12. Have you tried to build stdenv on **x86_64-darwin**?

I built

```sh
nix build github:eliasnaur/nixpkgs/master#stdenv
```

successfully. https://github.com/eliasnaur/nixpkgs includes this PR: https://github.com/eliasnaur/nixpkgs/commit/b420b223c82c18986fd68cc3608b956499d4fdb5.

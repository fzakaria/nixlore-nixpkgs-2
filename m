From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hammer: bump revision and fix build
Date: Sun, 22 May 2022 15:35:51 +0000
Message-ID: <173880.c1133921406@nixpkgs.nixlore.dev>
In-Reply-To: <173880@nixpkgs.nixlore.dev>
References: <173880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173880#issuecomment-1133921406
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a mismatched hash.

```
hash mismatch in fixed-output derivation '/nix/store/zm981g2h7z5a3mgcg8wwsy05g4s4gs8f-source':
  wanted: sha256:15wcynz8pgpz23icv184wsbmlgah50ld3c3ci5xbs5qys7qfc3z1
  got:    sha256:0pgkykbqfsj1n96pc67hq65ysi4qgmkl7iwp6pjf26cwgi963in4
```

typo or might upstream be modifying tags etc.?

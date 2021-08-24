From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-secrets: 3.8.1 -> 3.8.3
Date: Tue, 24 Aug 2021 09:46:52 +0000
Message-ID: <134625.c904491976@nixpkgs.nixlore.dev>
In-Reply-To: <134625@nixpkgs.nixlore.dev>
References: <134625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134625#issuecomment-904491976
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed the current version in nixpkgs has a hash mismatch, did upstream change their release assets?

```
hash mismatch in fixed-output derivation '/nix/store/78zdn9k9ww3bizp5y0gs4f7fg4inxp1a-source':
  wanted: sha256:1cxhg8gzr4ikgpnd8ih7r7l1raghp8vxn4fmmra9yas4526bg6si
  got:    sha256:10c6j7yas6xa147s3xvh3k2nzvgaykngzw2ykixsnb44dz88j4p0
```

For this one, the hash is correct, so merging this in.
Thanks for the PR!

From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xgboost 2.0.0 fails on darwin
Date: Wed, 18 Oct 2023 16:34:21 +0000
Message-ID: <257752.c1768926493@nixpkgs.nixlore.dev>
In-Reply-To: <257752@nixpkgs.nixlore.dev>
References: <257752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257752#issuecomment-1768926493
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching that, @hcho3. That did the trick, and xgboost is building again on Mac. I am updating my draft branch to this commit. What's your timeline for a 2.0.1 release? I'd rather use a formal release in nixpkgs' derivation than cherry pick an interim commit.

```
nix build github:nviets/nixpkgs/8ec018bcfbee692dc81d5ca8fbd23de8b5a14c74#xgboost
```

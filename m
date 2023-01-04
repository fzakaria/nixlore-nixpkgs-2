From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flutter: 3.0.4 -> 3.3.3, flutter.dart: 2.17.5 -> 2.18.2, add a flutter2 package for "legacy" dependents
Date: Wed, 04 Jan 2023 15:21:00 +0000
Message-ID: <189338.c1371064007@nixpkgs.nixlore.dev>
In-Reply-To: <189338@nixpkgs.nixlore.dev>
References: <189338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189338#issuecomment-1371064007
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i don't know if anything in this pr caused this but discovered this when doing a nixpkgs-review on a another pr
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/p7xlzhqarn1h4i3y2adqg0g1m5axyr57-fluffychat-1.2.0-deps-flutter-v2.10.5-x86_64-linux.tar.gz.drv':
>          specified: sha256-1PDX023WXRmRe/b1L+6Du91BvGwYNp3YATqYSQdPrRY=
>             got:    sha256-b4BSOTnA3118HnzG8knLxFBu9NVn5puG/XesacySo10=
> ```

That's completely irrelevant. The fluffychat needs to be updated.

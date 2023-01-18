From: "mfenniak" <mfenniak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python*Packages.jedi-language-server` is missing `lsprotocol`
Date: Wed, 18 Jan 2023 01:00:24 +0000
Message-ID: <211215.c1386308709@nixpkgs.nixlore.dev>
In-Reply-To: <211215@nixpkgs.nixlore.dev>
References: <211215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211215#issuecomment-1386308709
X-GitHub-Login: mfenniak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered the same build failure here, while updating nixpkgs from:
```
• Updated input 'nixpkgs':
    'github:NixOS/nixpkgs/befc83905c965adfd33e5cae49acb0351f6e0404' (2023-01-13)
  → 'github:NixOS/nixpkgs/6dccdc458512abce8d19f74195bb20fdb067df50' (2023-01-15)
```

(Diff: https://github.com/nixos/nixpkgs/compare/befc83905c965adfd33e5cae...6dccdc458512abce8d19f74195bb20fdb067)

I would guess that the cause is commit 246b3cd378de888c5acbed50deb690cfd44699fc, introduced by #208232, as it's a direct upgrade to the package impacted by this failure.  (@mweinelt)

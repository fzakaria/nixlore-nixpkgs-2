From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feather-wallet: init at 2.1.0
Date: Mon, 12 Sep 2022 21:32:23 +0000
Message-ID: <186382.c1244515813@nixpkgs.nixlore.dev>
In-Reply-To: <186382@nixpkgs.nixlore.dev>
References: <186382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186382#issuecomment-1244515813
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got the following error when tried to build:
```
error: hash mismatch in fixed-output derivation '/nix/store/8azf9ljrd559f3jam8gpyd38fc8syp2z-feather.drv':
         specified: sha256-gPNDd4hRwRCAQcvF3B+LG3tYFBkvFl5uIuF50CLcPm8=
            got:    sha256-chhuqWTcglsuDkjVsxdM72oty1gHZPisMvyPdbJPBnM=
```

Also it needs a rebasing.

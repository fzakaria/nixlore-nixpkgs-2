From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monai: init at 0.9.0
Date: Sat, 27 Aug 2022 17:27:02 +0000
Message-ID: <182263.c1229231941@nixpkgs.nixlore.dev>
In-Reply-To: <182263@nixpkgs.nixlore.dev>
References: <182263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182263#issuecomment-1229231941
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does fetch work for you? hydra seems to fail to get the correct file. Fails for me as well on `master`:

```
$ nix build -f. python3Packages.monai.src
error: hash mismatch in fixed-output derivation '/nix/store/52hh3z4fxv7cqb6nkpm05p4k4sc3550f-source.drv':
         specified: sha256-HxW9WYxt2a7fS9/1E9DtiH+SCTTJoxYBfgZqskYdcvI=
            got:    sha256-Kgi0m3OuLHCIo/gl35Hn2fyOWr2lcwNgswgKeWBGJPQ=
error:
```

From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangal: init at version 3.10.0
Date: Sun, 25 Sep 2022 17:42:52 +0000
Message-ID: <178002.c1257242670@nixpkgs.nixlore.dev>
In-Reply-To: <178002@nixpkgs.nixlore.dev>
References: <178002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178002#issuecomment-1257242670
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a different hash, and seems it also happens in ofborg 
```
error: hash mismatch in fixed-output derivation '/nix/store/gp9qgm8vr8k9bbpn09y50hg4yy0zc57s-mangal-3.10.0-go-modules.drv':
         specified: sha256-s8pb0CEzQseNY6vyxS3pxeagX/xvRH9SHiCOOJIPkrk=
            got:    sha256-ZgeG8S78/yS9KfEK1bZ3VlQGmZPBo9TXLQLz8rXOEGo=
error: 1 dependencies of derivation '/nix/store/vqvrh5lkln9iz2856dxxp6vid3k4r45w-mangal-3.10.0.drv' failed to build
```
Would you mind updating the hash? I'll merge it after that

From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtwebkit: fix build for darwin x86
Date: Thu, 27 Jan 2022 17:23:43 +0000
Message-ID: <156809.c1023464810@nixpkgs.nixlore.dev>
In-Reply-To: <156809@nixpkgs.nixlore.dev>
References: <156809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156809#issuecomment-1023464810
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I know that the build just timed out, so at the least I can offer that this branch rebased to master still results in:
```
$ nix-build $NIXPKGS -A qt512.qtwebkit      
/nix/store/ympd68208zsp7ckpd6y0ybcccmm6wa96-qtwebkit-5.212.0-alpha4
```

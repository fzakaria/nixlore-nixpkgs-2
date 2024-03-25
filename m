From: "jmikedupont2" <jmikedupont2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: yacy - distributed search engine
Date: Mon, 25 Mar 2024 12:47:44 +0000
Message-ID: <124254.c2017927507@nixpkgs.nixlore.dev>
In-Reply-To: <124254@nixpkgs.nixlore.dev>
References: <124254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124254#issuecomment-2017927507
X-GitHub-Login: jmikedupont2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/milahu/nur-packages/blob/master/pkgs/yacy/yacy.nix

Ok I tried this, how does it work?
```let
  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-23.11";  \
   pkgs = import nixpkgs { config = {}; overlays = []; };
in
{
  hello = pkgs.callPackage ./yacy.nix { };
}
``` 

added that and called nix-shell
it created things but no output. I looked at the code and I find todos. it this work in progress?

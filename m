From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkYarnPackage/mkYarnModules has no documentation
Date: Wed, 09 Jun 2021 06:23:48 +0000
Message-ID: <95821.c857417362@nixpkgs.nixlore.dev>
In-Reply-To: <95821@nixpkgs.nixlore.dev>
References: <95821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95821#issuecomment-857417362
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am currently looking to utilise yarn, followed the documentation here [nixos.wiki/wiki/Node.js](https://nixos.wiki/wiki/Node.js) which recommends it usage, however the examples given in the guide appear to be non functional.
> 
> ```
> [nix-shell:~]$ nix-build
> error: attribute 'name' missing, at /nix/store/bvd1riwpnm70apxvm1irxmixsk015f7f-nixpkgs-21.11pre294296.12e7af1cfb3/nixpkgs/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:239:15
> ```

try pname instead
if you get it working update the wiki

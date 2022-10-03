From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/direnv: init
Date: Mon, 03 Oct 2022 15:54:54 +0000
Message-ID: <192667.c1265675751@nixpkgs.nixlore.dev>
In-Reply-To: <192667@nixpkgs.nixlore.dev>
References: <192667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192667#issuecomment-1265675751
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > There are already about 5 ways to install nix-direnv. This adds a 6th that must additionally be supported. We already spend quite a bit of debugging time figuring out what version of nix-direnv someone has and how it was installed (as each installation procedure has different pitfalls), and this will (maybe) make this just a bit harder.

No this PR doesn't add another, it will allow you to replace [the existing instructions for NixOS](https://github.com/nix-community/nix-direnv#via-configurationnix-in-nixos) with much simpler ones, namely

```nix
{
  programs.direnv.enable = true;
}
```

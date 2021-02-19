From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 10081 packages disapeared from packages.json
Date: Fri, 19 Feb 2021 11:17:12 +0000
Message-ID: <110348.c782010897@nixpkgs.nixlore.dev>
In-Reply-To: <110348@nixpkgs.nixlore.dev>
References: <110348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110348#issuecomment-782010897
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug is probably here:

https://github.com/NixOS/nixpkgs/blob/b310f4915d350853d66cf3cec2762a25e4168647/pkgs/top-level/packages-config.nix#L37

@adisbladis did update the set names here too but I don't think sub-attributes work in that construct.

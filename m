From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broken iagno package
Date: Thu, 26 Nov 2020 12:09:12 +0000
Message-ID: <105028.c734261985@nixpkgs.nixlore.dev>
In-Reply-To: <105028@nixpkgs.nixlore.dev>
References: <105028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105028#issuecomment-734261985
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`excludePackages` should work for games too:

https://github.com/NixOS/nixpkgs/blob/7401ac641a17ad29da495108b609c4b225444a73/nixos/modules/services/x11/desktop-managers/gnome3.nix#L454-L460

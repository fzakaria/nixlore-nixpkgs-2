From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to link to pinned versions of the nix/NixOS/nixpkgs manuals?
Date: Tue, 27 Oct 2020 09:58:22 +0000
Message-ID: <101834.c717125501@nixpkgs.nixlore.dev>
In-Reply-To: <101834@nixpkgs.nixlore.dev>
References: <101834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101834#issuecomment-717125501
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can get it from the Hydra outputs of the `nixos.manual jobs`:

* For nixpkgs: https://hydra.nixos.org/job/nixos/release-20.09/nixpkgs.manual
* For NixOS: https://hydra.nixos.org/job/nixos/release-20.09/nixos.manual.x86_64-linux

Click on a recent evaluation (table row), and then a [Manual](https://hydra.nixos.org/build/129081374/download/1/nixpkgs/manual.html) link like this:

![image](https://user-images.githubusercontent.com/399535/97285986-3b32ea00-1843-11eb-9fe5-21e71876894f.png)

Answer thanks to @regnat.

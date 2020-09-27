From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] OVA deliverable fails to produce from failed virtualbox build
Date: Sun, 27 Sep 2020 16:19:40 +0000
Message-ID: <98949.c699655572@nixpkgs.nixlore.dev>
In-Reply-To: <98949@nixpkgs.nixlore.dev>
References: <98949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98949#issuecomment-699655572
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace I'm actually able to build `/nix/store/lvmriizvbjr28nszdc516g933ngk3d7n-nixos-ova-20.09beta-111781.gfedcba-x86_64-linux` from `nix-build nixos/release.nix -A ova` on `release-20.09` (da9dc616759846cfcf8563d9dd16342947b577f3).

Is it possible that this was due to some impurity and the build failure got cached by Hydra?

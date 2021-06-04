From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: calico
Date: Fri, 04 Jun 2021 11:00:15 +0000
Message-ID: <124071.c854617681@nixpkgs.nixlore.dev>
In-Reply-To: <124071@nixpkgs.nixlore.dev>
References: <124071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124071#issuecomment-854617681
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not started on the module, this is the flannel stuff though if you'd like to look over that setup:

package: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/flannel/default.nix
network module: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/flannel.nix
kubernetes module: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/cluster/kubernetes/flannel.nix 
test: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/flannel.nix

From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild using Nix 1.12pre fails to build VM of NixOS with Nix 1.11
Date: Mon, 18 Dec 2017 23:22:29 +0000
Message-ID: <191126.c1246016098@nixpkgs.nixlore.dev>
In-Reply-To: <191126@nixpkgs.nixlore.dev>
References: <191126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191126#issuecomment-1246016098
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-rebuild switch` from Nix 1.12 system to Nix 1.11 system may also fail, but only if it is not trivial, i.e. removing `nix.package = pkgs.nixUnstable;` from configuration is not enough, but removing it and simultaneously updating other packages may be.

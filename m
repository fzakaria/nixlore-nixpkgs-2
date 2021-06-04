From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails on 21.05: anonymous function called with unexpected argument 'gestures'
Date: Fri, 04 Jun 2021 17:19:34 +0000
Message-ID: <125620.c854886533@nixpkgs.nixlore.dev>
In-Reply-To: <125620@nixpkgs.nixlore.dev>
References: <125620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125620#issuecomment-854886533
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#118256 changed the argument name but forgot to update the nixos module at https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/nixos/modules/services/x11/window-managers/fvwm.nix#L7

cc @djwf

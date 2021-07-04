From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .xprofile is being sourced twice
Date: Sun, 04 Jul 2021 01:24:01 +0000
Message-ID: <119513.c873496346@nixpkgs.nixlore.dev>
In-Reply-To: <119513@nixpkgs.nixlore.dev>
References: <119513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119513#issuecomment-873496346
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/nixos/modules/services/x11/display-managers/default.nix#L42

This is where it is sourced once, not sure where it's sourced the second time

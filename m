From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: remove implicit profiles/all-hardware
Date: Sat, 12 Feb 2022 20:20:04 +0000
Message-ID: <128532.c1037449919@nixpkgs.nixlore.dev>
In-Reply-To: <128532@nixpkgs.nixlore.dev>
References: <128532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128532#issuecomment-1037449919
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rebased again

(this commit is basically just `git mv nixos/modules/installer/sd-card/sd-image.nix nixos/modules/profiles/base-sd-image.nix`, remove the `all-hardware.nix` import, and then put a stub where it used to be including both profiles)

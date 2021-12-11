From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/podman: Fix AppArmor support
Date: Sat, 11 Dec 2021 23:28:48 +0000
Message-ID: <146969.c991804016@nixpkgs.nixlore.dev>
In-Reply-To: <146969@nixpkgs.nixlore.dev>
References: <146969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146969#issuecomment-991804016
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to add apparmor-parser to the Podman wrapper instead to make it more useful in non-NixOS contexts.

@adisbladis This sounds great! I’m still learning a lot with Nix. It seems like instead adding it to `extraPackages` in the module works (I added a fixup commit atop showing that, which I think is sensible). I’m not sure the best way to go about doing that conditionally in the package, though.

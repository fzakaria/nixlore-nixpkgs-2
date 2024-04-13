From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch fails when targeting aarch64 from x86 machines
Date: Sat, 13 Apr 2024 11:18:45 +0000
Message-ID: <177873.c2053617245@nixpkgs.nixlore.dev>
In-Reply-To: <177873@nixpkgs.nixlore.dev>
References: <177873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177873#issuecomment-2053617245
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another workaround could be adding the aarch64 host as a remote builder on the source host.

Or you could try using binfmt stubs to emulate, but if you’re targeting a remote host anyway then it’s probably better to have that host do the building.

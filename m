From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify that nixos-rebuild's --target-host doesn't cause cross compilation
Date: Mon, 04 Apr 2022 20:30:08 +0000
Message-ID: <166838.c1087984482@nixpkgs.nixlore.dev>
In-Reply-To: <166838@nixpkgs.nixlore.dev>
References: <166838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166838#issuecomment-1087984482
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh cool, thank you @sternenseemann! I didn't realize I had the solution :-)

So we are looking at a documentation bug, not at an implemention bug.

@jkozak, it looks like you need to add a `nixpkgs.crossSystem` section similar to my example in the relevant configuration.nix.

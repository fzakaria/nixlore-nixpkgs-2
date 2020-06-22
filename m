From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemPackages: clean up
Date: Mon, 22 Jun 2020 11:01:56 +0000
Message-ID: <91213.c647445766@nixpkgs.nixlore.dev>
In-Reply-To: <91213@nixpkgs.nixlore.dev>
References: <91213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91213#issuecomment-647445766
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I assume that at least a perl is still in the closure for e.g. nixos-generate-config.

correct, but that changes hopefully in the future

>Well, why is this an improvement if the closure size isn't decreased?

it's cleaner when you have less. it don't really make sense to install these tools on any NixOS system

it might decrease in other situations. like the build output shows 5.53 MiB

might also save hydra builds and cache traffic

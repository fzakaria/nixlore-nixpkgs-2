From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: old/new swapped in `nix-build --check`?
Date: Fri, 26 Jun 2020 02:18:26 +0000
Message-ID: <91531.c649911996@nixpkgs.nixlore.dev>
In-Reply-To: <91531@nixpkgs.nixlore.dev>
References: <91531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91531#issuecomment-649911996
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code that prints this is this:

https://github.com/NixOS/nixpkgs/blob/a8efeed583652738414e3d93bb724ee9c05e70b6/pkgs/build-support/setup-hooks/patch-shebangs.sh#L91

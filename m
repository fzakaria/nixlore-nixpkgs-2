From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allowing NixOS VM's to be run on macOS
Date: Thu, 19 Jan 2023 20:17:35 +0000
Message-ID: <108984.c1397546034@nixpkgs.nixlore.dev>
In-Reply-To: <108984@nixpkgs.nixlore.dev>
References: <108984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1397546034
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to add NixOS modules to the `darwin.builder`'s `config`? If so, it's not clear how.

I ask because I'd like to run this on our `aarch64-darwin` CI machines, but enable the NixOS Tailscale module to make each `aarch64-darwin`'s `darwin.builder` available to our Hydra as a remote `aarch64-linux` builder, as well. (I believe this would also get around any host port 22 and/or macOS firewall issues.)

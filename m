From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager, refusing operation
Date: Tue, 02 Feb 2021 18:20:37 +0000
Message-ID: <108672.c771862863@nixpkgs.nixlore.dev>
In-Reply-To: <108672@nixpkgs.nixlore.dev>
References: <108672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108672#issuecomment-771862863
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The best way for bisecting it would be to write a test that triggers the issue. `./nixos/tests/gnome3.nix` should be a good starting point. Then, `nix-build` on the test file to bisect it. However, I haven't managed to find a configuration that reproduces it in the VM. Maybe it isn't event reproducible at all this way.

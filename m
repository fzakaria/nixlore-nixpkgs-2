From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unscd: init at 0.53
Date: Tue, 01 Jun 2021 19:19:03 +0000
Message-ID: <124019.c852383329@nixpkgs.nixlore.dev>
In-Reply-To: <124019@nixpkgs.nixlore.dev>
References: <124019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124019#issuecomment-852383329
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hold that.

@petabyteboy if you're down for a rabbithole, if I set `services.nscd.package = pkgs.unscd;` in `nixos/tests/google-oslogin/server.nix`, the test fails. It seems `unscd` isn't entirely transparent - you're sure it also still picks up custom NSS modules?

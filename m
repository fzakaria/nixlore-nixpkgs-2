From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Activation script for binfmt fails
Date: Sat, 04 Jul 2020 15:00:17 +0000
Message-ID: <90683.c653775966@nixpkgs.nixlore.dev>
In-Reply-To: <90683@nixpkgs.nixlore.dev>
References: <90683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90683#issuecomment-653775966
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `interpreter` has ultimately come from here:
https://github.com/NixOS/nixpkgs/blob/d3a40e7cfccba5f7362a5d14a2eedb5bfae3a661/lib/systems/default.nix#L114-L116

I assume most places which use this interpreter aren't symlinking to it, so they don't run into this bug.

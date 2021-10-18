From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: workrave fails to commit changes to dconf
Date: Mon, 18 Oct 2021 22:24:22 +0000
Message-ID: <92319.c946216262@nixpkgs.nixlore.dev>
In-Reply-To: <92319@nixpkgs.nixlore.dev>
References: <92319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92319#issuecomment-946216262
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As long as we haven't found a way to enable dconf from the program's derivation itself, I consider this a WONTFIX.

As described, workaround is `programs.dconf.enable = true;` on NixOS, and possibly a host-side dconf for nixpkgs on non-NixOS Linux systems.

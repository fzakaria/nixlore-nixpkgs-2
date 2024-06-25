From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musl as default instead of glibc
Date: Tue, 25 Jun 2024 17:50:14 +0000
Message-ID: <90147.c2189609428@nixpkgs.nixlore.dev>
In-Reply-To: <90147@nixpkgs.nixlore.dev>
References: <90147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90147#issuecomment-2189609428
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually not sure of the mechanism you'd use (perhaps something like `_module.args.pkgs = pkgs.pkgsMusl`?) but the branch you linked appears to merely contain musl-specific patches that haven't made it upstream yet. Likely useful but not necessary.

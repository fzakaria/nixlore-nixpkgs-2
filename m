From: "gtebbutt" <gtebbutt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: needs a ksmbd module
Date: Tue, 07 Oct 2025 17:09:31 +0000
Message-ID: <141226.c3377790750@nixpkgs.nixlore.dev>
In-Reply-To: <141226@nixpkgs.nixlore.dev>
References: <141226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141226#issuecomment-3377790750
X-GitHub-Login: gtebbutt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else coming across this when trying to set up `ksmbd`, there's still nothing in mainline `nixpkgs`, but there's an implementation at https://github.com/Mic92/dotfiles/blob/main/nixosModules/ksmbd.nix that makes for a useful starting point. 

Looks like it was actually documented in the wiki [for a while](https://wiki.nixos.org/w/index.php?title=KSMBD&action=history) until someone realised it wasn't actually part of the official repo and reverted the page.

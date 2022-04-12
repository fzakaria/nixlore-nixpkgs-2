From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix 2.7.0 issue with nix-commands for multiple output path derivations.
Date: Tue, 12 Apr 2022 11:02:29 +0000
Message-ID: <168354.c1096576972@nixpkgs.nixlore.dev>
In-Reply-To: <168354@nixpkgs.nixlore.dev>
References: <168354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168354#issuecomment-1096576972
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You’d probably have more success in the [nix issue tracker](https://github.com/NixOS/nix/issues/) ;)

It looks like an instance of https://github.com/NixOS/nix/issues/6286 , which has been fixed on master. Can you try with a more recent Nix? (`nix run nix -- profile install …`)?

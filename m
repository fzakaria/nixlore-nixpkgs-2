From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir_1_15: init at 1.15.0
Date: Sun, 29 Oct 2023 11:33:11 +0000
Message-ID: <238583.c1784076319@nixpkgs.nixlore.dev>
In-Reply-To: <238583@nixpkgs.nixlore.dev>
References: <238583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238583#issuecomment-1784076319
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason why the default elixir version was left at 1.14?  (i.e. why didn't we update `elixir = elixir_1_14;` in [`beam-modules/default.nix`](https://github.com/NixOS/nixpkgs/blob/245bad83a76503b804821b53e03ab4af1fad0423/pkgs/development/beam-modules/default.nix#L46)?)

Would it be fine if I opened a PR to do that in preparation for the 23.11 branch-off on 2023-11-13?

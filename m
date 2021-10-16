From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect documentation for networking.wireless.iwd.settings option
Date: Sat, 16 Oct 2021 22:06:35 +0000
Message-ID: <139218.c945013597@nixpkgs.nixlore.dev>
In-Reply-To: <139218@nixpkgs.nixlore.dev>
References: <139218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139218#issuecomment-945013597
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe my explanation was not very clear, but I’m talking about the documentation strings in [iwd.nix](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/networking/iwd.nix), which do not make it clear that `networking.wireless.iwd.settings` is written to `main.conf`, link to “supported options” that do not belong in `main.conf`, and provide an example that (afaik) has no effect in `main.conf`. So I do think this should be categorized as an issue with the NixOS documentation.

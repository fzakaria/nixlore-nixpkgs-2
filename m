From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keybase package is incomplete
Date: Fri, 01 Jan 2021 03:18:38 +0000
Message-ID: <108091.c753246750@nixpkgs.nixlore.dev>
In-Reply-To: <108091@nixpkgs.nixlore.dev>
References: <108091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108091#issuecomment-753246750
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

keybase.service is (somewhat by necessity) included in the NixOS module with the same name: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/keybase.nix

Have you tried services.keybase.enable = true;

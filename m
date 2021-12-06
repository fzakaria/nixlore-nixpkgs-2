From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Construct SSH options using arrays
Date: Mon, 06 Dec 2021 07:11:00 +0000
Message-ID: <148906.c986498274@nixpkgs.nixlore.dev>
In-Reply-To: <148906@nixpkgs.nixlore.dev>
References: <148906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148906#issuecomment-986498274
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, something really gnarly is going on here: `SSHOPTS` is being constructed from `NIX_SSHOPTS` and `NIX_SSHOPTS` is constructed from `SSHOPTS`. Should I take a crack at refactoring this to untangle them?

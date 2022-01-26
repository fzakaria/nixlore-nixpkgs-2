From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mlterm: build fails due to missing tar file (nixos-unstable)
Date: Wed, 26 Jan 2022 14:37:56 +0000
Message-ID: <156856.c1022258117@nixpkgs.nixlore.dev>
In-Reply-To: <156856@nixpkgs.nixlore.dev>
References: <156856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156856#issuecomment-1022258117
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/pull/156860

In the meantime, run `nix-build https://github.com/NixOS/nixpkgs/archive/fb2b2f59c83316e727dc679f1b8b65afd692cccb.tar.gz -A mlterm.src` and then your system should build again.

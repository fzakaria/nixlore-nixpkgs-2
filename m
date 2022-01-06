From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsclite ships a systemd service unit with an unreplaced ${prefix} variable
Date: Thu, 06 Jan 2022 08:04:36 +0000
Message-ID: <148538.c1006359231@nixpkgs.nixlore.dev>
In-Reply-To: <148538@nixpkgs.nixlore.dev>
References: <148538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148538#issuecomment-1006359231
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep in mind that this needs to point at `/etc/pcscd` if it is to be used for anything instead of into the nix store.

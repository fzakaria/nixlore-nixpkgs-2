From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt a convention for a *persistent* mutable systemd unit directory.
Date: Tue, 13 Apr 2021 12:55:17 +0000
Message-ID: <119306.c818712766@nixpkgs.nixlore.dev>
In-Reply-To: <119306@nixpkgs.nixlore.dev>
References: <119306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119306#issuecomment-818712766
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why don't we use `/usr/lib/systemd`? It is the place designated by upstream for units to be installed by the "pacckage manager" (`nixos-rebuild` in our case) and it would allow us use of `systemctl mask`.

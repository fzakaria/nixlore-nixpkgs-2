From: "charmoniumQ" <charmoniumQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager's nm-online kills nixos-rebuild
Date: Sun, 26 May 2024 03:46:39 +0000
Message-ID: <180175.c2132051333@nixpkgs.nixlore.dev>
In-Reply-To: <180175@nixpkgs.nixlore.dev>
References: <180175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-2132051333
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the problem that `nm-online` with `-s` on an already-up system hangs (what this thread seems to think)?

Or is the problem that `NetworkManager-wait-online.service` _should_ not have `-s` (what [upstream](https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/issues/1220) seems to think)?

It depends on what you think "wait for X" should mean when "X" has already happened. Should wait for the next X, or should it return immediately (no waiting necessary)?

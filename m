From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing is broken in stable
Date: Sun, 12 Jul 2020 01:19:24 +0000
Message-ID: <92271.c657158689@nixpkgs.nixlore.dev>
In-Reply-To: <92271@nixpkgs.nixlore.dev>
References: <92271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92271#issuecomment-657158689
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any problem running the system-wide service as another user than `syncthing` and in another home folder than `/var/lib/syncthing`.

Maybe instead to keep code in sync with home-manager, a flag like `runAsUserService` to start the service as `systemd.user.services` instead of `systemd.services` is a simple fix.

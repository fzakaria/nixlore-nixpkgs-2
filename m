From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpd: startWhenNeeded doesn't work in 22.05 release
Date: Sat, 11 Jun 2022 20:12:05 +0000
Message-ID: <175478.c1152991116@nixpkgs.nixlore.dev>
In-Reply-To: <175478@nixpkgs.nixlore.dev>
References: <175478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175478#issuecomment-1152991116
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until the PR is merged you can use `systemd.sockets.mpd.listenStreams = lib.mkBefore [ "" ];`.

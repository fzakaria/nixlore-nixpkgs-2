From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: start freshclan after network-online target
Date: Sun, 20 Feb 2022 14:35:18 +0000
Message-ID: <155207.c1046251407@nixpkgs.nixlore.dev>
In-Reply-To: <155207@nixpkgs.nixlore.dev>
References: <155207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155207#issuecomment-1046251407
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICS it's decoupled already upstream: https://github.com/Cisco-Talos/clamav/blob/c389dfa4c3af92b006ada4f7595bbc3e6df3f356/clamd/clamav-daemon.service.in

@rapenne-s would you mind pushing the change to this branch? I'd merge after that.

Also adding the backport label as I recently encountered the issue on my mailserver running NixOS 21.11.

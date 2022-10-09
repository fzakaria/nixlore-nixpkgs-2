From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waydroid: 1.3.0 -> 1.3.3
Date: Sun, 09 Oct 2022 16:29:21 +0000
Message-ID: <195234.c1272578749@nixpkgs.nixlore.dev>
In-Reply-To: <195234@nixpkgs.nixlore.dev>
References: <195234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195234#issuecomment-1272578749
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that https://github.com/waydroid/waydroid/commit/8dd2256d8513e6165a7993c3e03ed95344959e7b breaks the `waydroid` executable symlink with the current install commands. Changing the `make install` line to `make install PREFIX=$out USE_SYSTEMD=0 USE_NFTABLES=1` works for me.

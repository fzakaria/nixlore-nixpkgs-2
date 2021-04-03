From: "ldesgoui" <ldesgoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord silently fails to open links in firefox
Date: Sat, 03 Apr 2021 22:16:10 +0000
Message-ID: <118432.c812932942@nixpkgs.nixlore.dev>
In-Reply-To: <118432@nixpkgs.nixlore.dev>
References: <118432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118432#issuecomment-812932942
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does call the wrapper script, wihch appends to `LD_LIBRARY_PATH` so the paths set by `discord`'s wrapper are found and used first, hence the issue of `firefox-unwrapped` failing to start as it needs `nss_latest` and is given `nss`

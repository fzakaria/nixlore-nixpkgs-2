From: "jonboh" <jonboh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Navidrome: fails to connect to last.fm with DNS lookup failures
Date: Sun, 12 Oct 2025 07:48:33 +0000
Message-ID: <151550.c3394039526@nixpkgs.nixlore.dev>
In-Reply-To: <151550@nixpkgs.nixlore.dev>
References: <151550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151550#issuecomment-3394039526
X-GitHub-Login: jonboh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`"/run/systemd/resolve/stub-resolv.conf"` is now added to `BindReadOnlyPaths` on the service config, closing this issue.

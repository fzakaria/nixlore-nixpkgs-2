From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync: 3.3.5.40925 -> 3.8.5.50499
Date: Tue, 27 Dec 2022 19:36:09 +0000
Message-ID: <205954.c1366129794@nixpkgs.nixlore.dev>
In-Reply-To: <205954@nixpkgs.nixlore.dev>
References: <205954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205954#issuecomment-1366129794
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am still having trouble getting insync to start with this PR, both as-is and rebased onto nixpkgs master. Might I be missing something?
> 
> ```
> $ nix-build -A insync-v3
> ... 15 minutes of building pyside2 later ...
> $ result/bin/insync start --no-daemon
> Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
> /nix/store/xch0pgrcpmzs4pvx2iabd603hg8xmpp8-insync-3.8.4.50481/lib/insync/insync: symbol lookup error: /nix/store/xch0pgrcpmzs4pvx2iabd603hg8xmpp8-insync-3.8.4.50481/lib/insync/PySide2/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so: undefined symbol: _ZdlPvm, version Qt_5
> ```

That's interesting, which nixpkgs channel are you on?

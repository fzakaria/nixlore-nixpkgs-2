From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Fri, 24 Mar 2023 03:27:52 +0000
Message-ID: <221229.c1482198962@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1482198962
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It launched just fine for me under plasma wayland, and I _think_ it uses wayland

I'm also on plasma wayland. It is running on XWayland by default for me but works fine. I think it's good to merge as is.

> though not completely sure how to check if it's not xwayland :)

Besides `xeyes`. You can type `kwin` in KRunner (launcher) and select `Open KWin Debug console`. It will open a debug window with all opened Wayland/XWayland windows and their properties.

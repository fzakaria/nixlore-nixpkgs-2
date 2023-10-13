From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tor-browser: 12.5.6 -> 13.0
Date: Fri, 13 Oct 2023 09:13:11 +0000
Message-ID: <256934.c1761185174@nixpkgs.nixlore.dev>
In-Reply-To: <256934@nixpkgs.nixlore.dev>
References: <256934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256934#issuecomment-1761185174
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just replicated an update from 12.5.6 with existing state to 13.0 again and now it gets set correctly to `file:///run/user/1000/Tor-1/socks.socket` after the update.
Seems to have been some issue on my side, or perhaps I was just blind 😅.

This also still works when deleting `~/.local/share/tor-browser` before starting Tor Browser 13.

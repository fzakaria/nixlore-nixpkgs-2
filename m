From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `erlang` always wants to update to odbc version
Date: Mon, 27 Sep 2021 00:21:41 +0000
Message-ID: <139473.c927403671@nixpkgs.nixlore.dev>
In-Reply-To: <139473@nixpkgs.nixlore.dev>
References: <139473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139473#issuecomment-927403671
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just made a PR for the fix. I don't think it will have too much impact, since this just changes the name of the package, not it's reference in nix code.

---

regarding helix, I like it because things are improving fast at the moment. Lots of clever people contributing to it. However it's not feature complete at all. global search in repo is only on master (no plugin system yet).
So it's exciting because I feel the future is being built, but you have to tolerate some roughness around the edges. Feel free to revisit this in a couple of years :-)

Regarding rd, I always feel it's by getting the word out that something gets mature. Nix user are usually people interested in the bleeding edge and happy to file an issue (you have to be otherwise you can't use nix in the first place). That said though, take all the time you need to feel comfortable about it, it's important.

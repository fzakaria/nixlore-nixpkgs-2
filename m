From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux broken on macOS
Date: Sun, 21 Jun 2020 08:55:03 +0000
Message-ID: <91185.c647100026@nixpkgs.nixlore.dev>
In-Reply-To: <91185@nixpkgs.nixlore.dev>
References: <91185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91185#issuecomment-647100026
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There seems to be a significant number of maintainers for this package based on what I've seen in GitHub. Sorry for notifying you all, I have no idea who would have been the best person to notify.

I don't know what you're talking about, there are only two maintainers:

```
maintainers = with stdenv.lib.maintainers; [ thammers fpletz ];
```

(taken from pkgs/tools/misc/tmux/default.nix)

---

Also what @LnL7 said. I propose to close this, as this is not an issue with the module.

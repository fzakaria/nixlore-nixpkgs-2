From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: migrate to /etc/xonsh/xonshrc
Date: Sat, 03 Dec 2022 13:04:07 +0000
Message-ID: <204252.c1336156734@nixpkgs.nixlore.dev>
In-Reply-To: <204252@nixpkgs.nixlore.dev>
References: <204252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204252#issuecomment-1336156734
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder why this isn't mentioned in Xonsh's [release notes](https://github.com/xonsh/xonsh/blob/main/CHANGELOG.rst).

From the code change in xonsh/xonsh@0957c2d, it looks to me like it was with v0.12.0 (particularly xonsh/xonsh#4635), but [the release notes for that version](https://github.com/xonsh/xonsh/blob/c07155dbe2a86c9547326e91baaea3c47511c370/CHANGELOG.rst#v0120) only mention an _additional_ directory, from which configs will be loaded if present:

> **Changed:**
>
> * Both ``*.xsh`` and ``*.py`` files inside ``$XONSHRC_DIR`` will get loaded now.

(And the old path is still mentioned in https://xon.sh/xonshrc.html and https://xon.sh/platform-issues.html#path-helper .)

From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux term info isn't defined on mac, so default tmux package has unexpected behavior
Date: Sun, 27 Sep 2026 05:23:39 +0000
Message-ID: <204144.c5852957393@nixpkgs.nixlore.dev>
In-Reply-To: <204144@nixpkgs.nixlore.dev>
References: <204144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204144#issuecomment-5852957393
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't be an issue anymore.

```console
$ ls -1 /usr/share/terminfo/**/tmux*
/usr/share/terminfo/74/tmux
/usr/share/terminfo/74/tmux-256color
```

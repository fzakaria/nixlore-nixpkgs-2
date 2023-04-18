From: "stammfrei" <stammfrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME extensions app broken (TypeError: this._shellProxy is undefined)
Date: Tue, 18 Apr 2023 19:02:17 +0000
Message-ID: <220690.c1513659596@nixpkgs.nixlore.dev>
In-Reply-To: <220690@nixpkgs.nixlore.dev>
References: <220690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220690#issuecomment-1513659596
X-GitHub-Login: stammfrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using [stylix](https://github.com/danth/stylix) ?

I am using it and got the same Issue. I think this is because stylix changes gnome theme settings and something seems broken on the shell theme settings.

Disabling gnome and gtk target in stylix resolved the issue for me.

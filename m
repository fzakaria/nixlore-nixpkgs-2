From: "pniedzwiedzinski" <pniedzwiedzinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-gnome3 does not run as gui app
Date: Fri, 25 Sep 2020 14:35:26 +0000
Message-ID: <98759.c698965727@nixpkgs.nixlore.dev>
In-Reply-To: <98759@nixpkgs.nixlore.dev>
References: <98759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98759#issuecomment-698965727
X-GitHub-Login: pniedzwiedzinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved. I needed to add this to `.xinitrc`:

```
dbus-run-session -- dwm
```

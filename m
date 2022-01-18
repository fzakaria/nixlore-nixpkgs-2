From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: make GIO_EXTRA_MODULES a session variable, take two
Date: Tue, 18 Jan 2022 22:00:49 +0000
Message-ID: <151105.c1015873209@nixpkgs.nixlore.dev>
In-Reply-To: <151105@nixpkgs.nixlore.dev>
References: <151105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151105#issuecomment-1015873209
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the error seems to be this:
```
machine # [   85.194565] .gnome-shell-wr[974]: JS ERROR: TypeError: loginItem is null
machine # _startTimedLogin/tasks<@resource:///org/gnome/shell/gdm/loginDialog.js:1072:17
machine # run@resource:///org/gnome/shell/gdm/batch.js:62:33
machine # runTask@resource:///org/gnome/shell/gdm/batch.js:134:51
machine # process@resource:///org/gnome/shell/gdm/batch.js:193:25
machine # nextTask@resource:///org/gnome/shell/gdm/batch.js:151:14
machine # process@resource:///org/gnome/shell/gdm/batch.js:204:18
machine # _start@resource:///org/gnome/shell/gdm/batch.js:159:14
machine # run@resource:///org/gnome/shell/gdm/batch.js:163:14
machine # _startTimedLogin@resource:///org/gnome/shell/gdm/loginDialog.js:1124:38
machine # _onTimedLoginRequested@resource:///org/gnome/shell/gdm/loginDialog.js:1131:14
```
Google shows no hits.

I'm going to try to run the test a couple more times, sorry for the noise
@ofborg test gnome

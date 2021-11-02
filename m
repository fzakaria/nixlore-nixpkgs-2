From: "haizaar" <haizaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland by default now on KDE (??) + clock broken
Date: Tue, 02 Nov 2021 23:18:34 +0000
Message-ID: <143272.c958386484@nixpkgs.nixlore.dev>
In-Reply-To: <143272@nixpkgs.nixlore.dev>
References: <143272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143272#issuecomment-958386484
X-GitHub-Login: haizaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at `plasmashell`'s process env, indeed `TZDIR` env is not defined there. Is that the issue you are trying to point out?
```
cat /proc/1374/environ  |tr '\0' '\n' |grep TZDIR
```
(The above returns nothing)

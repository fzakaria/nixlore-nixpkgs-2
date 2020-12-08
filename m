From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Plasma 5.20
Date: Tue, 08 Dec 2020 20:53:32 +0000
Message-ID: <104810.c741012700@nixpkgs.nixlore.dev>
In-Reply-To: <104810@nixpkgs.nixlore.dev>
References: <104810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104810#issuecomment-741012700
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's something wrong with the panel and its effect on kwin... maximized windows don't take the panel into account anymore and just disappear behind the panel.
> Not sure whether that's a problem on our side or upstream.

`journalctl -e -t xsession` shows this several times:

```
kf.windowsystem: Could not find any platform plugin
```

I have a suspicion that this is the problem.

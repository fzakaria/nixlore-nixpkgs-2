From: "ajgon" <ajgon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer: desktop file not working
Date: Sun, 13 Dec 2020 22:20:45 +0000
Message-ID: <105094.c744078155@nixpkgs.nixlore.dev>
In-Reply-To: <105094@nixpkgs.nixlore.dev>
References: <105094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105094#issuecomment-744078155
X-GitHub-Login: ajgon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got the same issue recently, with exact same outputs. An extra information which may help is, that `~/.local/share/teamviewer15/logfiles/gui.log` contains:

```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```

This may be related to `wrapQtAppsHook` issue?

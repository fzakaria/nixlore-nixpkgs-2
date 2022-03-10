From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KeePassXC 2.6.6 crashes when opening file chooser (no GSettings schemas)
Date: Thu, 10 Mar 2022 09:43:45 +0000
Message-ID: <163482.c1063858661@nixpkgs.nixlore.dev>
In-Reply-To: <163482@nixpkgs.nixlore.dev>
References: <163482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163482#issuecomment-1063858661
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce. On the console I get only this output:

```
$ keepassxc 
QXcbIntegration: Cannot create platform OpenGL context, neither GLX nor EGL are enabled
Qt: Session management error: networkIdsList argument is NULL
qt.qpa.xcb: QXcbConnection: XCB error: 3 (BadWindow), sequence: 2608, resource id: 16779914, major code: 40 (TranslateCoords), minor code: 0
```

What desktop environment & display manager are you using? I'm on KDE.

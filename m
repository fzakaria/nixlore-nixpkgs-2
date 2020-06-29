From: "dawidsowa" <dawidsowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] persepolis: 3.1.0 -> 3.2.0
Date: Mon, 29 Jun 2020 12:05:19 +0000
Message-ID: <91719.c651073236@nixpkgs.nixlore.dev>
In-Reply-To: <91719@nixpkgs.nixlore.dev>
References: <91719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91719#issuecomment-651073236
X-GitHub-Login: dawidsowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like it is not properly wrapped with `libsForQt5.callPackage`?
> 
> ```
> $ persepolis 
> Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
> qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
> This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
> 
> Aborted (core dumped)
> ```

I've tested it, and the same happened on version 3.1.0.
I can try to fix it, but in a separate PR.

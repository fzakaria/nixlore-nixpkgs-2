From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: 86.0 -> 86.0.1
Date: Fri, 12 Mar 2021 04:29:17 +0000
Message-ID: <116020.c797226492@nixpkgs.nixlore.dev>
In-Reply-To: <116020@nixpkgs.nixlore.dev>
References: <116020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116020#issuecomment-797226492
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was quick. How did your testing go? Mine isn't finished yet, but Firefox hangs on start and then crashes on Sway (Wayland).

```
❯ ./result/bin/firefox
Gdk-Message: 04:49:00.498: Lost connection to Wayland compositor.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Exiting due to channel error.
Crash Annotation GraphicsCriticalError: |[C0][GFX1-]: Receive IPC close with reason=AbnormalShutdown (t=5.99497)
```

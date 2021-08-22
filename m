From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Session Crashes with Auto-Login
Date: Sun, 22 Aug 2021 08:46:16 +0000
Message-ID: <103746.c903235068@nixpkgs.nixlore.dev>
In-Reply-To: <103746@nixpkgs.nixlore.dev>
References: <103746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-903235068
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately job.preStart appears to force X for me. :(

Not for me, I still see "Windowing System -  Wayland" in the About dialog (and process listings also confirm this).

I noticed that Ubuntu has `ExecStartPre=/usr/lib/gdm3/gdm-wait-for-drm` in its display-manager.service file. There's some other differences in that `.service` file that might be worth looking into.

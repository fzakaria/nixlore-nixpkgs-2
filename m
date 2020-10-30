From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] Network manager applet crashes on login
Date: Fri, 30 Oct 2020 11:33:28 +0000
Message-ID: <99197.c719501255@nixpkgs.nixlore.dev>
In-Reply-To: <99197@nixpkgs.nixlore.dev>
References: <99197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99197#issuecomment-719501255
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can trigger this crash not only on login, but also by restarting i3 window manager or by changing xrandr configuration. In my case, the login crash was caused by calling xrandr from i3 config.

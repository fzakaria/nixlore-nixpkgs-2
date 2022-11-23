From: "jrgiacone" <jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox Coredump wayland nvidia
Date: Wed, 23 Nov 2022 17:32:51 +0000
Message-ID: <202560.c1325431914@nixpkgs.nixlore.dev>
In-Reply-To: <202560@nixpkgs.nixlore.dev>
References: <202560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202560#issuecomment-1325431914
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you get the crash reporter dialog and are you submitting a report?

there is no crash screen that shows up, it launches as normal just without any GPU acceleration and works fine on x11 if I run via xmonad, the issue does not show up on other distributions as far as I can tell, I can look more into it on my arch SSD. The cordedump shows up in my logs via "journalctl -p 3 -b"

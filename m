From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lens: init at 3.6.7
Date: Wed, 11 Nov 2020 10:46:29 +0000
Message-ID: <101325.c725350491@nixpkgs.nixlore.dev>
In-Reply-To: <101325@nixpkgs.nixlore.dev>
References: <101325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101325#issuecomment-725350491
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also on GNOME 3. My normal user doesn't get any logs but I've tried it on a clean user with firefox in its profile (`nix-env -i`) and got this when clicking links:

stderr
```
/nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23/bin/bash: symbol lookup error: /usr/lib/libc.so.6: undefined symbol: _dl_fatal_printf, version GLIBC_PRIVATE
/usr/bin/xdg-open: line 883: x-www-browser: command not found
/nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23/bin/bash: symbol lookup error: /usr/lib/libc.so.6: undefined symbol: _dl_fatal_printf, version GLIBC_PRIVATE
/usr/bin/xdg-open: line 883: iceweasel: command not found
/usr/bin/xdg-open: line 883: seamonkey: command not found
/usr/bin/xdg-open: line 883: mozilla: command not found
/usr/bin/xdg-open: line 883: epiphany: command not found
/usr/bin/xdg-open: line 883: konqueror: command not found
/usr/bin/xdg-open: line 883: chromium: command not found
/usr/bin/xdg-open: line 883: chromium-browser: command not found
/usr/bin/xdg-open: line 883: google-chrome: command not found
/usr/bin/xdg-open: line 883: www-browser: command not found
/usr/bin/xdg-open: line 883: links2: command not found
/usr/bin/xdg-open: line 883: elinks: command not found
/usr/bin/xdg-open: line 883: links: command not found
/usr/bin/xdg-open: line 883: lynx: command not found
/usr/bin/xdg-open: line 883: w3m: command not found
xdg-open: no method available for opening 'https://k8slens.dev/licenses/eula.md'
```
I'm running NixOS 20.09.

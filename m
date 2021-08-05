From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium's crashpad-handler returns `--database is required` if `XDG_CONFIG_HOME` is not writable
Date: Thu, 05 Aug 2021 09:14:48 +0000
Message-ID: <132702.c893300629@nixpkgs.nixlore.dev>
In-Reply-To: <132702@nixpkgs.nixlore.dev>
References: <132702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132702#issuecomment-893300629
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if the Snap package behaves the same. I just tried to run `env XDG_CONFIG_HOME=/dev/null chromium` on `Debian GNU/Linux 10 (buster)` and there it crashes (at least via SSH it causes a core dump while it normally just prints `[6083:6083:0805/111405.090644:ERROR:browser_main_loop.cc(1386)] Unable to open X display.`). Anyway, unfortunately I don't have time to handle/investigate this.

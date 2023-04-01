From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime text 4: cannot save files that require sudo (gksudo and pkexec not found)
Date: Sat, 01 Apr 2023 23:59:45 +0000
Message-ID: <224074.c1493175421@nixpkgs.nixlore.dev>
In-Reply-To: <224074@nixpkgs.nixlore.dev>
References: <224074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224074#issuecomment-1493175421
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I meant the journal output when Sublime tries to move the file. And maybe also check if Sublime has `pkexec` on `PATH` with `strings /proc/$(pgrep -f sublime-text)/environ | rg '^PATH='`

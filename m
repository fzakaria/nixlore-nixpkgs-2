From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome builtin screenshot tries to write a file with null filename
Date: Mon, 03 Aug 2020 05:15:11 +0000
Message-ID: <94130.c667807284@nixpkgs.nixlore.dev>
In-Reply-To: <94130@nixpkgs.nixlore.dev>
References: <94130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94130#issuecomment-667807284
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit peculiar that you do set these xdg user dirs with home-manager and you don't see them in your environment. Would you agree? Also, does home-manager instructs to use `\$` in these strings? I'd try at first `$` unquoted.

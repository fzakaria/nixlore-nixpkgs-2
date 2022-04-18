From: "hyphenrf" <hyphenrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 42: gnome-online-accounts fails to load any webkit view after upgrade
Date: Mon, 18 Apr 2022 19:01:45 +0000
Message-ID: <169201.c1101663881@nixpkgs.nixlore.dev>
In-Reply-To: <169201@nixpkgs.nixlore.dev>
References: <169201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169201#issuecomment-1101663881
X-GitHub-Login: hyphenrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

minimally, `env XDG_DATA_DIRS= gnome-control-center online-accounts` still produces the nullptr dereference and breaks webkit.

here's [strace.log](https://github.com/NixOS/nixpkgs/files/8507540/strace.log) with 20k string limit

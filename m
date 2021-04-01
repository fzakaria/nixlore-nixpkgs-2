From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.30.6 -> 2.32.0
Date: Thu, 01 Apr 2021 19:25:55 +0000
Message-ID: <117991.c812121593@nixpkgs.nixlore.dev>
In-Reply-To: <117991@nixpkgs.nixlore.dev>
References: <117991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117991#issuecomment-812121593
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The webkitgtk update is nothing I'd like to revert, since it covers three arbitrary code execution CVEs, one of which is known by Apple to be actively exploited.

https://webkitgtk.org/security/WSA-2021-0003.html

I reported this to the gnome folks and their response was, that it works against geary 40 :/

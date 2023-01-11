From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: add option "restrictNetwork"
Date: Wed, 11 Jan 2023 00:11:25 +0000
Message-ID: <200225.c1378062399@nixpkgs.nixlore.dev>
In-Reply-To: <200225@nixpkgs.nixlore.dev>
References: <200225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200225#issuecomment-1378062399
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps you could run a web server on the host at some non-privileged port? Perhaps python's [`http.server`](https://docs.python.org/3/library/http.server.html)?
Indeed the `server` vm I suggested doesn't seem very useful, except perhaps to confirm that it is unaffected.

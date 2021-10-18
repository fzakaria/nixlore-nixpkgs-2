From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plover.dev and plover.stable will not start. Error is: Xlib.error.DisplayConnectionError: Can't connect to display ":0": b'No protocol specified\n'
Date: Mon, 18 Oct 2021 18:51:32 +0000
Message-ID: <141797.c946065515@nixpkgs.nixlore.dev>
In-Reply-To: <141797@nixpkgs.nixlore.dev>
References: <141797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141797#issuecomment-946065515
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the plover you're running is `python3.6-plover` but if it was from on unstable it would be `python3.9-plover`

> Try opening plover in a pure shell and running it.

works

check if the plover file is qt wrapped `vim $(which plover)`

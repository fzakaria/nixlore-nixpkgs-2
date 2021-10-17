From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plover.dev and plover.stable will not start. Error is: Xlib.error.DisplayConnectionError: Can't connect to display ":0": b'No protocol specified\n'
Date: Sun, 17 Oct 2021 02:25:45 +0000
Message-ID: <141797.c945037651@nixpkgs.nixlore.dev>
In-Reply-To: <141797@nixpkgs.nixlore.dev>
References: <141797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141797#issuecomment-945037651
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

your root nixos channel is quite old which is probably the reason you're having this problem as plover is coming from that.
in nixos 21.05 and unstable there's a qt wrapper applied which fixes this

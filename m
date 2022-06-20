From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keybase-gui doesn't start
Date: Mon, 20 Jun 2022 03:23:11 +0000
Message-ID: <177872.c1159925323@nixpkgs.nixlore.dev>
In-Reply-To: <177872@nixpkgs.nixlore.dev>
References: <177872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177872#issuecomment-1159925323
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW @MichaelAkvo, to confirm some information:

Are you running on x11 or wayland?

On wayland electron apps have to be run without sandboxing to avoid a known issue on NixOS: `keybase-gui --no-sandbox` would start if it is the case.

From a terminal you could also check the output of `echo $XDG_SESSION_TYPE` (in my case `wayland`)

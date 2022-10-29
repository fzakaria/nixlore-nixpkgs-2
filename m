From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-facebook: add new required config option
Date: Sat, 29 Oct 2022 23:43:55 +0000
Message-ID: <198525.c1296023694@nixpkgs.nixlore.dev>
In-Reply-To: <198525@nixpkgs.nixlore.dev>
References: <198525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198525#issuecomment-1296023694
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I force-pushed to fix the commit message, but looking at it now, this shouldn't be required.

Mautrix defaults to `standard`, see https://github.com/mautrix/python/blob/690f4702cbdf1145646a6deebd21946a6338854c/mautrix/bridge/user.py#L131.

What error do you get when this option isn't set?

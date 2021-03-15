From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] bepasty: 0.5.0 -> 1.0.0
Date: Mon, 15 Mar 2021 18:20:13 +0000
Message-ID: <116429.c799643526@nixpkgs.nixlore.dev>
In-Reply-To: <116429@nixpkgs.nixlore.dev>
References: <116429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116429#issuecomment-799643526
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > use nix-update or invalidate it and put the one in nix-build expected.
> 
> Invalidating meaning replacing e.g. a leading 1 with a 0.
> For PyPI, you get also get it from https://pypi.org/project/bepasty/#copy-hash-modal-9b2695cc-eba4-41ec-9369-d9bf4bdaaeda.

I say the hashes shown on pypi.org, but they have they have the wrong length:
Old hash: 1y3smw9620w2ia4zfsl2svb9j7mkfgc8z1bzjffyk1w5vryhwikh
pypy : ae06ffc4562f678e09506c3e4587c955f83ab2d13fcbf62363a5d2c0edf64247

EDIT: I updated the hash with `nix-update` as @SuperSandro2000  suggested, shoud be right now.

I left the workaround mentioned in the code as is, maybe it's not needed anymore? https://github.com/NixOS/nixpkgs/blob/e08ee18bd98473dc9ff7a9f4f69564b24381a193/pkgs/tools/misc/bepasty/default.nix#L19-L21

From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Moonraker and optional runtime dependencies
Date: Mon, 12 Jun 2023 17:47:44 +0000
Message-ID: <236834.c1587797184@nixpkgs.nixlore.dev>
In-Reply-To: <236834@nixpkgs.nixlore.dev>
References: <236834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236834#issuecomment-1587797184
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I guess I need to say something.

First of all, for NixOS distribution it will probably be better to set `SYS_MOD_PATH` to `None`, as that should enable direct importing. I might be wrong though.

~~Then, how come that moonraker takes longer to build?~~ Oh, I see now.

Technically, it shouldn't even require any patching whatsoever — it just adds the search paths, it doesn't prevent searching in the PYTHON_PATH IIUC

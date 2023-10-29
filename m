From: "MrFreezeex" <MrFreezeex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonmail-bridge GUI missing
Date: Sun, 29 Oct 2023 10:49:47 +0000
Message-ID: <255523.c1784063989@nixpkgs.nixlore.dev>
In-Reply-To: <255523@nixpkgs.nixlore.dev>
References: <255523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255523#issuecomment-1784063989
X-GitHub-Login: MrFreezeex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you launch in `--cli` mode you need to `login` and then get the info you need for thunderbird with `info`.

> WARN[Oct 29 09:44:05.339] Failed to create lock file; another instance is running

If you don't see the CLI (it prints a little bridge in ASCI and wait for input) that's probably because of that try to kill the running bridge or remove manually the lockfile (I don't know where it is though).

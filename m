From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove the `dontUnpack` flag from `mkDerivation` and make `src` optional.
Date: Sat, 01 Jul 2023 21:46:49 +0000
Message-ID: <240940.c1616147317@nixpkgs.nixlore.dev>
In-Reply-To: <240940@nixpkgs.nixlore.dev>
References: <240940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240940#issuecomment-1616147317
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my case I was just echoing the script contents in `installPhase`, i.e. `echo "ls /tmp" > $out/bin/tmpls`.

Sounds like you're looking for `pkgs.runCommand`, or even `pkgs.writeShellScriptBin`?

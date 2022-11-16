From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Wed, 16 Nov 2022 14:32:35 +0000
Message-ID: <201027.c1317115711@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#issuecomment-1317115711
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems good. Is there any way this can be handeled automatically so a derivation that uses flutter automatically uses fakeSdk when being called via nixShell? (e.g. nix shell nixpkgs#firmware-updater or regular nix-shell) Perhaps a hook that is called in the shell that just appends the fake sdk at the beginning of the path if it detects that it's a nix shell environment.

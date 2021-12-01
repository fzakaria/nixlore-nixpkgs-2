From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware is really big
Date: Wed, 01 Dec 2021 21:26:44 +0000
Message-ID: <148197.c984069013@nixpkgs.nixlore.dev>
In-Reply-To: <148197@nixpkgs.nixlore.dev>
References: <148197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148197#issuecomment-984069013
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

¯\\\_(ツ)\_/¯

Sounds about right I guess. I frankly don't know enough about multi-output packages to gauge what issus there could be.

What happens when a new folder is added at the root of the package, and we don't list it as one of the outputs? (I guess we could `mv` folders to their outputs, and have a `leftover` dir... we might even decide of a threshold necessary to split the output if splitting is costly?)

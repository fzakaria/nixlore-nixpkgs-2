From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.invisible-watermark: init at 0.1.5
Date: Fri, 07 Oct 2022 19:50:03 +0000
Message-ID: <194961.c1272034366@nixpkgs.nixlore.dev>
In-Reply-To: <194961@nixpkgs.nixlore.dev>
References: <194961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194961#issuecomment-1272034366
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada I'm trying to use `pythonRelaxDepsHook` for the first time but when I add it to the list of `nativeBuildInputs`, the file permissions of the binary in `$out/bin` no longer have an executable bit and the binary is no longer automatically wrapped. This also happens when I don't add `pythonRelaxDeps = true;`. Is this a known problem? Could this be happening because the wheel is unpacked and then repacked? Maybe that is a lossy operation. Any ideas on how to fix it other than not using `pythonRelaxDepsHook`?

Not that I know, but I need to investigate.

Will see if I have sometime to understand what is happening.

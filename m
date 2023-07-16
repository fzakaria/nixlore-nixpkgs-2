From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] musescore: 4.0.2 -> 4.1.0
Date: Sun, 16 Jul 2023 09:30:06 +0000
Message-ID: <243298.c1637035656@nixpkgs.nixlore.dev>
In-Reply-To: <243298@nixpkgs.nixlore.dev>
References: <243298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243298#issuecomment-1637035656
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again for the help @reckenrode . Regarding the `CMAKE_OSX_ARCHITECTURES x86_64` thing: So you tested this build on an m1 aarch64 darwin machine? I wonder whether we can / should contribute this fix, and my patch upstream.

Also, regarding the `postInstall`, Do you get eventually also a `$out/bin/mscore` binary? Is `$out/Applications/mscore.App` needed in addition to `$out/bin/mscore`?

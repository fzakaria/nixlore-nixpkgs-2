From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kernel: Added optional support for consoleLogLevel
Date: Mon, 31 Jul 2023 15:34:45 +0000
Message-ID: <246342.c1658613470@nixpkgs.nixlore.dev>
In-Reply-To: <246342@nixpkgs.nixlore.dev>
References: <246342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246342#issuecomment-1658613470
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > For the record, the use of `lib.optional` are regarded by some as potentially harmful

Well TIL.
Seems to me like a mistake you'd only make once.

Either `lib.optional` or `lib.optionals` is fine with me then

From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teams-for-linux: 1.2.8 -> 1.3.2
Date: Thu, 07 Sep 2023 06:26:12 +0000
Message-ID: <249081.c1709547533@nixpkgs.nixlore.dev>
In-Reply-To: <249081@nixpkgs.nixlore.dev>
References: <249081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249081#issuecomment-1709547533
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that changing electron to version `electron_24` makes Teams usable again.

BTW: @Arcayr , how did you get the debug log? The only thing I could get was rather non-informative stack trace via `journalctl`. Neither `teams-for-linux --webDebug`, nor `teams-for-linux --appLogLevel ...` helped.

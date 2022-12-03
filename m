From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Seafile WebDAV extension (dependencies, package, and integration to seafile service)
Date: Sat, 03 Dec 2022 08:53:11 +0000
Message-ID: <171878.c1336116764@nixpkgs.nixlore.dev>
In-Reply-To: <171878@nixpkgs.nixlore.dev>
References: <171878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171878#issuecomment-1336116764
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @greizgh Did a rebase and the error vanished, but test still fails with a timeout on starting seahub. Might be that my machine is simply too slow.

Tests were flaky because of sleep conditions, it should be fixed by https://github.com/NixOS/nixpkgs/pull/195253.

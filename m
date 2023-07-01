From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcord: 4.2.0 -> 4.3.0, add updateScript
Date: Sat, 01 Jul 2023 22:40:26 +0000
Message-ID: <240974.c1616167671@nixpkgs.nixlore.dev>
In-Reply-To: <240974@nixpkgs.nixlore.dev>
References: <240974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240974#issuecomment-1616167671
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Webcord from this PR works for me.

But the switch to electron 25 makes `webcord-vencord` crash(segfault) on launch in Wayland.
Should we override electron_25 to electron_24 for the `webcord-vencord` package?

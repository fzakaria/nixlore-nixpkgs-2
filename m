From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 253.3 -> 253.5
Date: Tue, 30 May 2023 18:15:16 +0000
Message-ID: <229610.c1568867223@nixpkgs.nixlore.dev>
In-Reply-To: <229610@nixpkgs.nixlore.dev>
References: <229610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229610#issuecomment-1568867223
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius That fix wasn't [merged](https://github.com/systemd/systemd/pull/25948) until significantly after [this release](https://github.com/systemd/systemd-stable/releases/tag/v253.4)

Alright, but my question is more generic than this:

- are we going to jump to 253.X for X > 4 containing the fix?
- if we not, shouldn't we patch it **now** here to avoid having to deal with broken boot later on?

We have the opportunity to do it here and spare ourselves bug reports.

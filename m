From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: substitute* should fail when `--replace` fails
Date: Fri, 11 Aug 2023 21:50:03 +0000
Message-ID: <248565.c1675439244@nixpkgs.nixlore.dev>
In-Reply-To: <248565@nixpkgs.nixlore.dev>
References: <248565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248565#issuecomment-1675439244
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No way.
I am using it in my codes for TDE.
Their old tqt3 code uses a custom ersatz autotools script, and it searches in hardcoded paths.
Worse, they ship configuration codes for a plethora of OSes, and many of them do not have identical hardcoded paths.

I can survive a warning, but not an error.

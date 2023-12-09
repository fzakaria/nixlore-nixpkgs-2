From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd journal remote and related
Date: Sat, 09 Dec 2023 12:38:25 +0000
Message-ID: <189277.c1848398451@nixpkgs.nixlore.dev>
In-Reply-To: <189277@nixpkgs.nixlore.dev>
References: <189277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189277#issuecomment-1848398451
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cross-linking to my comment at [ae896e0#commitcomment-133828003](https://github.com/NixOS/nixpkgs/commit/ae896e090efca856718a979041dd07dbc7ff2109#commitcomment-133828003):
> 
> I asked about the maintenance state of it in [mail-archive.com/systemd-devel@lists.freedesktop.org/msg45126.html](https://www.mail-archive.com/systemd-devel@lists.freedesktop.org/msg45126.html), upstream is hesitant to drop it, but the whole HTTP stack definitely is very untested. It's still using gnutls, and systemd plans to unify on openssl.
> 
> I'm glad we now have VM tests to provide some regression testing downstream in NixOS at least, thank you for that!

I can answer easily that systemd journald is going to very well maintained as it's now part of the core product of netdata and they have been contributing many fixes and changes: https://learn.netdata.cloud/docs/logs/systemd-journal/passive-journal-centralization-with-encryption-using-self-signed-certificates etc.

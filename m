From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd journal remote and related
Date: Sat, 09 Dec 2023 12:35:23 +0000
Message-ID: <189277.c1848397822@nixpkgs.nixlore.dev>
In-Reply-To: <189277@nixpkgs.nixlore.dev>
References: <189277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189277#issuecomment-1848397822
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-linking to my comment at https://github.com/NixOS/nixpkgs/commit/ae896e090efca856718a979041dd07dbc7ff2109#commitcomment-133828003:

I asked about the maintenance state of it in https://www.mail-archive.com/systemd-devel@lists.freedesktop.org/msg45126.html, upstream is hesitant to drop it, but the whole HTTP stack definitely is very untested. It's still using gnutls, and systemd plans to unify on openssl.

I'm glad we now have VM tests to provide some regression testing downstream in NixOS at least, thank you for that!

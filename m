From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop?: .telegram-desktop-wrapped crashes because of QT_QPA_PLATFORM=wayland, but normal telegram-desktop starts up fine
Date: Mon, 27 Feb 2023 06:14:00 +0000
Message-ID: <218370.c1445769347@nixpkgs.nixlore.dev>
In-Reply-To: <218370@nixpkgs.nixlore.dev>
References: <218370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218370#issuecomment-1445769347
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can patch tdesktop to avoid it generating any desktop entry, and optionally provide one ourselves, let me investigate about this in coming days.

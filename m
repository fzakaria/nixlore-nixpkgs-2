From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable LIRC
Date: Wed, 14 Jul 2021 15:23:07 +0000
Message-ID: <127918.c879986148@nixpkgs.nixlore.dev>
In-Reply-To: <127918@nixpkgs.nixlore.dev>
References: <127918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127918#issuecomment-879986148
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed now. LIRC is broken on 4.16: https://forums.gentoo.org/viewtopic-t-1079866-start-0.html

@GrahamcOfBorg build linux_4_4 linux_latest

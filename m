From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacula: fix for #89057 - systemd and bacula fight
Date: Tue, 15 Dec 2020 19:45:51 +0000
Message-ID: <106689.c745524298@nixpkgs.nixlore.dev>
In-Reply-To: <106689@nixpkgs.nixlore.dev>
References: <106689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106689#issuecomment-745524298
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alyssais - I tried it, but bacula-fd needs to run as root. :-/

It **might** [be possible](https://www.bacula.org/5.0.x-manuals/en/main/main/Bacula_Security_Issues.html#SECTION004730000000000000000) to avoid that, but I haven't dug into this in any detail at all.

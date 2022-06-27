From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logseq: 0.7.0 -> 0.7.5
Date: Mon, 27 Jun 2022 13:17:30 +0000
Message-ID: <179013.c1167341924@nixpkgs.nixlore.dev>
In-Reply-To: <179013@nixpkgs.nixlore.dev>
References: <179013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179013#issuecomment-1167341924
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Around this version logseq added support for the [logseq protocol](https://docs.logseq.com/#/page/Logseq%20Protocol) (`logseq://`), shouldn't we have a handler for it?
Something like:
`xdg.mime.defaultApplications."x-scheme-handler/logseq" = "logseq.desktop"`

From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dogdns: install shell completions and man page
Date: Mon, 09 Nov 2020 10:10:19 +0000
Message-ID: <103192.c723911856@nixpkgs.nixlore.dev>
In-Reply-To: <103192@nixpkgs.nixlore.dev>
References: <103192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103192#issuecomment-723911856
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you checked the closure size ? bringing pandoc in is huge. As much as I love having manpages, maybe it should be gated behing a withManpage flag.

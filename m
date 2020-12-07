From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 97: php-calendar-8.0.0: 1 advisory [6.1]
Date: Mon, 07 Dec 2020 16:21:45 +0000
Message-ID: <106226.c740022737@nixpkgs.nixlore.dev>
In-Reply-To: <106226@nixpkgs.nixlore.dev>
References: <106226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106226#issuecomment-740022737
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CVE is related to the PECL named calendar and not the builtin extension named calendar (which is the one we ship).

Btw, @ckauhaus Is there a way to block these false positives for this extension?

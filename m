From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dovecot(v 2.3.20): flaky tests
Date: Sat, 13 May 2023 17:09:45 +0000
Message-ID: <231525.c1546712530@nixpkgs.nixlore.dev>
In-Reply-To: <231525@nixpkgs.nixlore.dev>
References: <231525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231525#issuecomment-1546712530
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a short-term solution, to just solved your immediate issue, you can just use `overrideAttrs` to set `doCheck = false`.

Besides that… check if you can get more verbose logs, maybe open a bugreport upstream? Or ask about it in #dovecot on OFTC, cmouse has helped me out there in the past.

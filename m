From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: add pgo support
Date: Sun, 27 Mar 2022 02:04:11 +0000
Message-ID: <164646.c1079815588@nixpkgs.nixlore.dev>
In-Reply-To: <164646@nixpkgs.nixlore.dev>
References: <164646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646#issuecomment-1079815588
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I consider this ready for a final round of review and of course tests.

Tested on
- Firefox 98.0.2
- Firefox 91.7.1esr

Disabled PGO on
- Thunderbird: Wants to connect to the internet
- Librewolf: Gets stuck during profiling, doesn't terminate
- Firefox (aarch64-linux): Gets stuck during profiling, doesn't terminate

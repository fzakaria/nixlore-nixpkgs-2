From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dtv-scan-tables: use version from linuxtv.org
Date: Mon, 16 Jan 2023 00:00:54 +0000
Message-ID: <210907.c1383291012@nixpkgs.nixlore.dev>
In-Reply-To: <210907@nixpkgs.nixlore.dev>
References: <210907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210907#issuecomment-1383291012
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we would only have the one dtv-scan-tables package. I moved the package to top-level, so it would potentially receive automatic updates. I'm for removing the fork, given that it is somewhat outdated. Furthermore, I'm not a tvheadend user however, so I can't test whether they work.

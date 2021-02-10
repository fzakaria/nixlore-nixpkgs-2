From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $SOURCE_DATE_EPOCH is always 1 if `src=` points to a local directory
Date: Wed, 10 Feb 2021 21:14:22 +0000
Message-ID: <112595.c777040579@nixpkgs.nixlore.dev>
In-Reply-To: <112595@nixpkgs.nixlore.dev>
References: <112595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112595#issuecomment-777040579
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In one case `set-source-date-epoch-to-latest.sh` would gone as always producing "1", on another - all the year-1980 workarounds.
Cleanup and win-win, don't you agree?

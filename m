From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: add extension parameter
Date: Tue, 10 Aug 2021 13:55:32 +0000
Message-ID: <133350.c896049494@nixpkgs.nixlore.dev>
In-Reply-To: <133350@nixpkgs.nixlore.dev>
References: <133350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133350#issuecomment-896049494
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit strange to add a parameter that doesn't affect the output and there are too many ways to specify it validly.
Can we just do `renamed="$TMPDIR/download.zip"`?

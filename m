From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpkgconf: 1.8.0 -> 1.9.2
Date: Sat, 10 Sep 2022 09:44:52 +0000
Message-ID: <185531.c1242686174@nixpkgs.nixlore.dev>
In-Reply-To: <185531@nixpkgs.nixlore.dev>
References: <185531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185531#issuecomment-1242686174
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, build2 is pretty tightly bound to libpkgconf, so we'll want to pin the version anyway.

Current versions of build2 use their own fork of libpkgconf with a restarted version epoch (https://github.com/build2/build2/blob/87201b1c10769606214e27e64e88af5b835cb56f/manifest#L22). Looks like it's due for an update anyway, so I'll probably do both at the same time.

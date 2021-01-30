From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: fix cross-compile to x86
Date: Sat, 30 Jan 2021 19:02:04 +0000
Message-ID: <111282.c770264691@nixpkgs.nixlore.dev>
In-Reply-To: <111282@nixpkgs.nixlore.dev>
References: <111282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111282#issuecomment-770264691
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite the title, this can be tested on x86 because compiling to musl is considered cross-compiling. So `pkgsCross.musl64.mesa` is a reproducer. N.B., mesa proceeds further but still does not succeed; there are other issues with mesa itself I have not addressed here.

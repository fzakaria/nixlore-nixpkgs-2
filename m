From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.x86_64-unknown-redox: fix evaluation of stdenv
Date: Fri, 10 Dec 2021 06:32:04 +0000
Message-ID: <149927.c990655435@nixpkgs.nixlore.dev>
In-Reply-To: <149927@nixpkgs.nixlore.dev>
References: <149927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149927#issuecomment-990655435
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change is good, but do you know why this didn't eval before? We shouldn't need linux in the supported platforms to be able to eval/build pkgsCross.x86_64-unknown-redox.stdenv.cc.libc, as far as I'm aware

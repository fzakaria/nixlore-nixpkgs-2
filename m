From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkvtoolnix is not building on Darwin
Date: Thu, 12 Aug 2021 01:25:37 +0000
Message-ID: <132675.c897275123@nixpkgs.nixlore.dev>
In-Reply-To: <132675@nixpkgs.nixlore.dev>
References: <132675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132675#issuecomment-897275123
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't mind my comment about switching to Qt 5.15, it's not ready yet: #125548.

But using default `stdenv` should fix the configure phase, unless LLVM 7 doesn't work with Qt 5.12 (which I didn't test and it takes too long to recompile mkvtoolnix again).

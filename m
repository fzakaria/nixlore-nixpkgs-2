From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROOT doesn't compile on Big Sur but the binary cache works
Date: Tue, 29 Jun 2021 00:52:26 +0000
Message-ID: <128576.c870145294@nixpkgs.nixlore.dev>
In-Reply-To: <128576@nixpkgs.nixlore.dev>
References: <128576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128576#issuecomment-870145294
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it is coming from
https://github.com/root-project/root/blob/a89eb12f83228833842813c4b690a2033778316b/core/CMakeLists.txt#L150
~I suppose you should also have /System/Library/PrivateFrameworks/CoreSymbolication.framework~ **edit:** I see you've already investigated this.
Would be nice to see compilation logs of `root.overrideAttrs (_: { NIX_DEBUG=1; })`

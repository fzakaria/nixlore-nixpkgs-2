From: "JohnTitor" <JohnTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable dataframe support in nushell
Date: Sat, 14 Jan 2023 08:35:16 +0000
Message-ID: <210646.c1382691984@nixpkgs.nixlore.dev>
In-Reply-To: <210646@nixpkgs.nixlore.dev>
References: <210646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210646#issuecomment-1382691984
X-GitHub-Login: JohnTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The release note says:
> Nu's dataframe support is extensive, impressive, and very useful to users who rely on it. However, it comes at a high cost in terms of compile time, binary size, and complexity. Starting with version 0.72, dataframe commands are no longer included in the release binaries published on GitHub or the default binaries published via package managers (like Homebrew, winget, Scoop). As a result of this change, the main Nu executable is now about 50% smaller.

This sounds sensible to me, and following the same way as other package managers would make some sense (I'd be surprised if a package works differently between some package managers). But this isn't a strong opinion, if you believe it's an acceptable trade-off, feel free to add it.

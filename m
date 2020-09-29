From: "valencik" <valencik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: embree fails to build on macOS
Date: Tue, 29 Sep 2020 00:04:56 +0000
Message-ID: <99049.c700345829@nixpkgs.nixlore.dev>
In-Reply-To: <99049@nixpkgs.nixlore.dev>
References: <99049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99049#issuecomment-700345829
X-GitHub-Login: valencik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly (to me, perhaps not to others) I can build embree via homebrew with:
`brew install --build-from-source embree`

I've also tried modifying the embree derivation by [copying some of the cmake flags from the homebrew definition](https://github.com/Homebrew/homebrew-core/blame/fa5a718eed99599c3d887619dc86d5608d9399ee/Formula/embree.rb#L23-L29), but the same error remained.

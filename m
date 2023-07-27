From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: use stdenv libc++ on Darwin
Date: Thu, 27 Jul 2023 20:31:21 +0000
Message-ID: <245641.c1654527599@nixpkgs.nixlore.dev>
In-Reply-To: <245641@nixpkgs.nixlore.dev>
References: <245641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245641#issuecomment-1654527599
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 245641` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- darwin.openwith
- mnemosyne
- mnemosyne.dist

  4 packages failed to build:

- anki
- anki.dist
- anki.doc
- anki.man

  18 packages built:

- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- swift (swiftPackages.swift)
- swift-format (swiftPackages.swift-format)
- swift.man (swiftPackages.swift.man)
- swiftPackages.XCTest
- swiftPackages.clang
- swiftPackages.stdenv
- swiftPackages.swift-docc
- swiftPackages.swift-driver
- swiftPackages.swift-unwrapped
- swiftPackages.swift-unwrapped.dev
- swiftPackages.swift-unwrapped.doc
- swiftPackages.swift-unwrapped.lib
- swiftPackages.swift-unwrapped.man
- swiftPackages.swiftNoSwiftDriver
- swiftPackages.swiftNoSwiftDriver.man
- swiftpm (swiftPackages.swiftpm)
- swiftPackages.xcbuild (swiftPackages.xcodebuild)

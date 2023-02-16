From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jdk11_webkit: init
Date: Thu, 16 Feb 2023 08:10:12 +0000
Message-ID: <216611.c1432681683@nixpkgs.nixlore.dev>
In-Reply-To: <216611@nixpkgs.nixlore.dev>
References: <216611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216611#issuecomment-1432681683
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently stuck at:

```
openjfx-modular-sdk> Build file '/build/source/build.gradle' line: 4031
openjfx-modular-sdk> * What went wrong:
openjfx-modular-sdk> A problem occurred evaluating root project 'source'.
openjfx-modular-sdk> > Could not resolve all files for configuration ':web:icu'.
openjfx-modular-sdk>    > Could not resolve :icu4c-71_1-data-bin-l.
openjfx-modular-sdk>      Required by:
openjfx-modular-sdk>          project :web
openjfx-modular-sdk>       > Could not resolve :icu4c-71_1-data-bin-l.
openjfx-modular-sdk>          > Could not get resource 'https://download.eclipse.org/eclipse/updates/4.6/R-4.6.3-201703010400/plugins/icu4c-71_1-data-bin-l.zip'.
openjfx-modular-sdk>             > Could not HEAD 'https://download.eclipse.org/eclipse/updates/4.6/R-4.6.3-201703010400/plugins/icu4c-71_1-data-bin-l.zip'.
openjfx-modular-sdk>                > download.eclipse.org: Temporary failure in name resolution
openjfx-modular-sdk>       > Could not resolve :icu4c-71_1-data-bin-l.
openjfx-modular-sdk>          > Could not get resource 'https://github.com/unicode-org/icu/releases/download/release-71-1/icu4c-71_1-data-bin-l.zip'.
openjfx-modular-sdk>             > Could not HEAD 'https://github.com/unicode-org/icu/releases/download/release-71-1/icu4c-71_1-data-bin-l.zip'.
openjfx-modular-sdk>                > github.com: Temporary failure in name resolution
```

The file is available for download at https://github.com/unicode-org/icu/releases/tag/release-71-1 , not sure how to make Gradle accept it?

links:
- https://github.com/openjdk/jfx11u/blob/11.0.19%2B0/build.gradle#L4031
- https://github.com/unicode-org/icu/releases/tag/release-71-1

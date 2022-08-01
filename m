From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pypdf2: 2.8.0 -> 2.9.0
Date: Mon, 01 Aug 2022 16:35:25 +0000
Message-ID: <184504.c1201442853@nixpkgs.nixlore.dev>
In-Reply-To: <184504@nixpkgs.nixlore.dev>
References: <184504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184504#issuecomment-1201442853
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkg-review successfully build

```
1 package failed to build:
maigret

12 packages built:
bookletimposer diffoscope diffoscopeMinimal krop odoo pdf-quench python310Packages.pdfposter python310Packages.pypdf2 xml2rfc python39Packages.pdfposter python39Packages.pypdf2 python39Packages.xml2rfc
```
`maigret` is already broken upstream and this shouldn't be related to `pypdf2`.

Release notes of version 2.9 doesn't contain any breaking changes. LGTM

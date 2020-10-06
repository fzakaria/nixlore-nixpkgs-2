From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediawiki: 1.34.2 -> 1.35.0
Date: Tue, 06 Oct 2020 19:59:05 +0000
Message-ID: <99490.c704519905@nixpkgs.nixlore.dev>
In-Reply-To: <99490@nixpkgs.nixlore.dev>
References: <99490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99490#issuecomment-704519905
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I correct in assuming [this](https://github.com/NixOS/nixpkgs/issues/93263) is resolved by this PR?

The CVE description is the following so I guess yes.

`resources/src/mediawiki.page.ready/ready.js in MediaWiki before 1.35 allows remote attackers to force a logout and external redirection via HTML content in a MediaWiki page.`

I can't find which CVE from the changelog its correspond to though.

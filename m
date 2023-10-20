From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-28
Date: Fri, 20 Oct 2023 08:55:32 +0000
Message-ID: <257792.c1772343281@nixpkgs.nixlore.dev>
In-Reply-To: <257792@nixpkgs.nixlore.dev>
References: <257792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257792#issuecomment-1772343281
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Upstream I see no open bugs on that test.  [The last one](https://bz.apache.org/SpamAssassin/show_bug.cgi?id=8068) sounds fixed in our current version.

The "fix" was to add a 1 second sleep, which is probably just not enough sometimes.  Let's just diasble the test.

From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: Fix tests on darwin
Date: Tue, 04 Jan 2022 09:06:33 +0000
Message-ID: <152728.c1004635328@nixpkgs.nixlore.dev>
In-Reply-To: <152728@nixpkgs.nixlore.dev>
References: <152728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152728#issuecomment-1004635328
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh I've just noticed this is aimed at master and staging already has libjxl 0.6.1. It would probably be best to retarget this at staging and retest.

OK, I've rebased on staging and resubmitted. (The same rpath error was present in the newer version, and fixed by this PR)

> if it generates more than 500 rebuilds, send it to staging

Is there a way to see how many packages are going to need rebuilding, following a given package change?

> p.s. rebuilds on staging are quite taxing

no kidding, it occupied my MBP for a good 16 hours or so 😬

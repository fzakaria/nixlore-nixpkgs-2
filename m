From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: 0.14.3 -> 0.14.5
Date: Wed, 23 Feb 2022 00:10:59 +0000
Message-ID: <161322.c1048330920@nixpkgs.nixlore.dev>
In-Reply-To: <161322@nixpkgs.nixlore.dev>
References: <161322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161322#issuecomment-1048330920
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think ofborg is just saying that the PR causes so much stuff to rebuild that it skipped the check?

Yes, it often fails with anything that causes a stdenv rebuild.

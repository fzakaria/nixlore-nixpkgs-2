From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.certifi: Update and use system ca-bundle
Date: Sat, 10 Dec 2022 14:34:02 +0000
Message-ID: <205127.c1345277596@nixpkgs.nixlore.dev>
In-Reply-To: <205127@nixpkgs.nixlore.dev>
References: <205127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205127#issuecomment-1345277596
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, apparently it didn't cover all the cases.  I hoped it would work better.

Right now I see `pytest-param-files`, `more-itertools`, `google-auth`* and there will probably be more.  Any idea about a more general fix, or will we add cacert or certifi as some input to each of them?

\* for `google-auth` only part of the test failures is due to the missing certs

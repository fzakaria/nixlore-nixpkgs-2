From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] perl536Packages.XMLLibXML: fix broken test
Date: Fri, 14 Jul 2023 13:36:32 +0000
Message-ID: <243466.c1635877658@nixpkgs.nixlore.dev>
In-Reply-To: <243466@nixpkgs.nixlore.dev>
References: <243466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243466#issuecomment-1635877658
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW the test failure is due to an improvement in libxml2 (something that used to not parse correctly now parses successfully); the test will just be updated to make it harder to parse again but there is no bug in the perl XML-LibXML module here; so this is safe to ignore until next version.

EDIT: if https://github.com/shlomif/perl-XML-LibXML/pull/80 is merged by tomorrow morning I'll update the PR to apply the patch instead of skipping the test, but it's fine either way -- I wouldn't wait for this.

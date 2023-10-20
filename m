From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-09-28
Date: Fri, 20 Oct 2023 08:23:52 +0000
Message-ID: <257792.c1772297269@nixpkgs.nixlore.dev>
In-Reply-To: <257792@nixpkgs.nixlore.dev>
References: <257792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257792#issuecomment-1772297269
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] One of `spamassassin`'s tests fails sometimes.  I see the same even in past months sometimes (i.e. not new in this PR): https://hydra.nixos.org/job/nixpkgs/staging-next/spamassassin.x86_64-linux/all
Maybe just drop the test if noone feels like investigating?  Maintainers: @alyssais, @qknight.

  Upstream I see no open bugs on that test.  [The last one](https://bz.apache.org/SpamAssassin/show_bug.cgi?id=8068) sounds fixed in our current version.

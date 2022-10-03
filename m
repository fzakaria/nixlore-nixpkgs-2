From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-09-29
Date: Mon, 03 Oct 2022 16:16:29 +0000
Message-ID: <193494.c1265703414@nixpkgs.nixlore.dev>
In-Reply-To: <193494@nixpkgs.nixlore.dev>
References: <193494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193494#issuecomment-1265703414
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few hundred other various regressions, too: https://hydra.nixos.org/eval/1782953?compare=1782933

A larger cluster I noticed is due to two rust crates getting broken by rustc update (socket2, mdbook) &ndash; and they're vendored inside many individual packages.  I can't say I know what to do about these.

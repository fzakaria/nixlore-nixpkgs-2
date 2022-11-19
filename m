From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libva: 2.15.0 -> 2.16.0
Date: Sat, 19 Nov 2022 09:38:34 +0000
Message-ID: <198990.c1320845782@nixpkgs.nixlore.dev>
In-Reply-To: <198990@nixpkgs.nixlore.dev>
References: <198990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198990#issuecomment-1320845782
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke build of `intel-media-driver`: https://hydra.nixos.org/build/198821403
Updating to the next release would conflict with the Debian's patch that we apply.

/cc also the other maintainer: @jfrankenau.
(Note that when this got merged, no breaking changes were allowed in `staging` for a few days already.  Though I expect the transition didn't get much publicity.)

From: "vancluever" <vancluever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xscreensaver warning
Date: Wed, 15 Nov 2023 16:52:19 +0000
Message-ID: <130218.c1812904255@nixpkgs.nixlore.dev>
In-Reply-To: <130218@nixpkgs.nixlore.dev>
References: <130218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130218#issuecomment-1812904255
X-GitHub-Login: vancluever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've taken the notes here (and the module/test code from @aidalgol) and collected them in the submitted #267697. The patch works great, and module tests pass.

Will be driving the module shortly. One thing I think might need to be taken into consideration is this now adds stuff that sort of overlaps with home-manager, so that should probably be kept in mind (that's more a note for using the HM support though and not here I think).

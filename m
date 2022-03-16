From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: move out of firefox directory
Date: Wed, 16 Mar 2022 19:20:47 +0000
Message-ID: <160980.c1069525216@nixpkgs.nixlore.dev>
In-Reply-To: <160980@nixpkgs.nixlore.dev>
References: <160980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160980#issuecomment-1069525216
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps better to do them the same way, be it attribute or import.  Naming it `buildFirefox` might sound a bit weird if used for `thunderbird`, but maybe a more important part is for `common.nix` to be clear that it's not just for Firefox but also for these different builds.

As for `rustc` etc. I expect they're mainly about the `version` attribute passed to `common.nix`.  We already maintain some variants because of ESR (and thunderbird also follows ESR schedule).  But I'm only guessing what librewolf does here.

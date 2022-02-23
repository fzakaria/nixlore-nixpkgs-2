From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stunnel: Make free-form
Date: Wed, 23 Feb 2022 01:37:44 +0000
Message-ID: <152065.c1048375940@nixpkgs.nixlore.dev>
In-Reply-To: <152065@nixpkgs.nixlore.dev>
References: <152065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152065#issuecomment-1048375940
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per @mohe2015 's suggestion, this PR now converts stunnel into a free-form module, rather than merely adding text-based extraConfig escape hatches.

This is now a more invasive change.  I believe I've preserved backward compatibility: I added tests for the existing functionality in a separate commit before changing anything.

Please have another look.  Thanks!

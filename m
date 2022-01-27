From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] imagemagick: apply upstream patch to fix perlPackages.ImageMagick
Date: Thu, 27 Jan 2022 00:54:35 +0000
Message-ID: <156920.c1022743271@nixpkgs.nixlore.dev>
In-Reply-To: <156920@nixpkgs.nixlore.dev>
References: <156920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156920#issuecomment-1022743271
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR. I saw that upstream seems to have fixed the issue in https://github.com/ImageMagick/ImageMagick/commit/62845d5672eca4446b952dd0ab2e3e0dab0309d4. Could you fetch that commit instead (via fetchpatch) and target `master`? We'll backport to 21.11 then.

Edit: I already checked that the linked commit results in a succesful PerlMagick build.

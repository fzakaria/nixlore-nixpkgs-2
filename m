From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: delete the NIX_COREFOUNDATION_RPATH sledgehammer
Date: Fri, 21 Apr 2023 08:14:16 +0000
Message-ID: <226048.c1517452777@nixpkgs.nixlore.dev>
In-Reply-To: <226048@nixpkgs.nixlore.dev>
References: <226048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226048#issuecomment-1517452777
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Risky changes to core packages are not allowed now.  I don't know darwin stuff really, but at least it's my understanding that this PR can't be merged for 23.05 anymore, according to the schedule: https://github.com/NixOS/nixpkgs/issues/223562

So perhaps wait a couple of weeks?  Either way, for the jobset it's better to put the tested commits atop some nixpkgs version that's known to be OK-ish (e.g. master), so that it doesn't mix failures coming from various sources.  For example, even `stdenv` won't build for x86_64-darwin on the current `staging-next` branch (and `staging` probably as well).

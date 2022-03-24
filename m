From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: stop static binaries referencing libs
Date: Thu, 24 Mar 2022 09:51:30 +0000
Message-ID: <156510.c1077439373@nixpkgs.nixlore.dev>
In-Reply-To: <156510@nixpkgs.nixlore.dev>
References: <156510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156510#issuecomment-1077439373
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reverted this PR "fast"... well some of the bigger issues were known here for weeks without much sense of progress towards fixing.  The point is to keep progressing with `staging-next` stabilization; `openssl` changes are problematic there because they rebuild darwin stdenvs, so this PR was blocking everything else rebuild-wise.

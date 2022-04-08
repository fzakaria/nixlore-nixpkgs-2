From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: fix compiler detection
Date: Fri, 08 Apr 2022 06:49:58 +0000
Message-ID: <167808.c1092500592@nixpkgs.nixlore.dev>
In-Reply-To: <167808@nixpkgs.nixlore.dev>
References: <167808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167808#issuecomment-1092500592
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the huge rebuild is quite a complication.  We already picked the commit for 21.11 and are rebuilding it now, so it seems that comes first: https://github.com/NixOS/nixpkgs/pull/167647

Then it will be a question whether to just do normal staging (i.e. drop this PR as the change is there already) or restrict the rebuild of this PR, at least to cause no rebuild on Linux.

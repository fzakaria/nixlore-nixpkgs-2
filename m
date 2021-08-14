From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sat, 14 Aug 2021 12:11:12 +0000
Message-ID: <131928.c898886460@nixpkgs.nixlore.dev>
In-Reply-To: <131928@nixpkgs.nixlore.dev>
References: <131928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131928#issuecomment-898886460
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> EDIT: Given that the patch is huge maybe that flag is the better option.

Indeed and upstream has no intention of backporting this to e. g. GHC 8.10.6 unfortunately. Given that this affects all GHC packages we have, rebasing the patch could turn out to be significant work.

From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: fix on macOS
Date: Thu, 01 Dec 2022 16:16:22 +0000
Message-ID: <202754.c1334014960@nixpkgs.nixlore.dev>
In-Reply-To: <202754@nixpkgs.nixlore.dev>
References: <202754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202754#issuecomment-1334014960
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could do it the other way around too: sapling by default could have a `nodejs` dep for the webserver (it's probably the best feature by a mile so having it under-specified seems like a bit of a shame) and have a `saplingMinimal` for just cloning if we ever do a `fetchSapling` codepath. There's precedent for both, I think; generally Nix packages try to be "maximally useful" and enable most of the features it can, if it isn't a huge burden.

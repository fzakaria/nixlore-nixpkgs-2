From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libnitrokey: init at 3.8
Date: Sun, 26 Mar 2023 14:11:29 +0000
Message-ID: <223242.c1484108248@nixpkgs.nixlore.dev>
In-Reply-To: <223242@nixpkgs.nixlore.dev>
References: <223242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223242#issuecomment-1484108248
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, I hope to get the feedback in this PR (draft). It was primarily a choice caused by the splitting off of libnitrokey, which KaiHa already maintains indirectly as bundled part of nitrokey-app. I also consider adding myself to the maintainers, as I intend to use a relatively new Nitrokey 3 in the near future and probably need to follow the upstream more closely for updates. But for the moment I wait for #221656 because it can also use the standalone libnitrokey (e.g. adding support for Nitrokey Pro to nitropy) and I'll propose to add it once it is possible (it has to be added to the nitropy wrapper as it is not a build dependency; I already have a patch locally).

Please don't add a maintainer to a list without consent first, even if it sounds like a good idea. Better: let the maintainer add themselves in a future PR if that's needed at all.

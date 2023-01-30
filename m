From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] iosevka: use buildNpmPackage
Date: Mon, 30 Jan 2023 13:39:40 +0000
Message-ID: <213481.c1408649178@nixpkgs.nixlore.dev>
In-Reply-To: <213481@nixpkgs.nixlore.dev>
References: <213481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213481#issuecomment-1408649178
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have split the commit. To avoid the version change being introduced here, #213243 can be merged first and then I'll rebase.

I have removed `iosevka` from `node-packages.json`, but not regenerated. Would that be necessary?

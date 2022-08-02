From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_18: 1.18.4 -> 1.18.5
Date: Tue, 02 Aug 2022 09:33:33 +0000
Message-ID: <184617.c1202250194@nixpkgs.nixlore.dev>
In-Reply-To: <184617@nixpkgs.nixlore.dev>
References: <184617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184617#issuecomment-1202250194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested that locally then zowoq retargeted the branch and I didn't retest that because I already tested the change and that was confirmed by ofborg being green.

Normally GitHub also discards the CI status of old commits almost immediately and if ofborg is not that busy it can be done after 30 minutes. I don't know how they where still green at that point. They shouldn't even if ofborg is not done yet.

> The nix code also had a comment stating this should be dropped with the next bump containing the patch.

Not on my branch https://github.com/NixOS/nixpkgs/pull/184617/files#diff-f251c3ef2dce7eb702c35d8698843d7fa89577a9dc660dbda6df7a8e8a1f5202R176-R184 even though that I rebased my branch yesterday. Also technically there wasn't a comment in the nix code that that patch should be dropped when 1.18.5 hits https://github.com/NixOS/nixpkgs/commit/4d1e04c00fe2ab1dd485ae198be56f97b7fff41f#diff-f251c3ef2dce7eb702c35d8698843d7fa89577a9dc660dbda6df7a8e8a1f5202R191-R196 .

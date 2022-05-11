From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Enable crash reporter by default.
Date: Wed, 11 May 2022 19:42:43 +0000
Message-ID: <171900.c1124219280@nixpkgs.nixlore.dev>
In-Reply-To: <171900@nixpkgs.nixlore.dev>
References: <171900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171900#issuecomment-1124219280
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As stated in https://github.com/NixOS/nixpkgs/pull/146784#issuecomment-974700781, fixing crash reporting requires that someone packages https://github.com/mozilla/dump_syms and uses it to upload debug symbols to Mozilla servers on a per-build basis.

Edit: Ah, I see that https://github.com/NixOS/nixpkgs/pull/171900#issuecomment-1120503983 says basically the same thing.

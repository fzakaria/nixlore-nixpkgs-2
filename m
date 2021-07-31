From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc 8.x: fix cross compilation to windows
Date: Sat, 31 Jul 2021 11:45:20 +0000
Message-ID: <132199.c890336119@nixpkgs.nixlore.dev>
In-Reply-To: <132199@nixpkgs.nixlore.dev>
References: <132199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132199#issuecomment-890336119
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see there are also derivations for 8.6 / 8.8 / 9.0 / head. Should I try to replicate these patches in those files? Or maybe put these changes in some overlay and import it from multiple ghc versions?

Yes, that'd be great. Just replicate the changes in the different derivations, reducing code duplication is a concern for another day (see <https://github.com/NixOS/nixpkgs/issues/123599>).

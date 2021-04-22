From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [staging-next] python and other fixes
Date: Thu, 22 Apr 2021 00:45:19 +0000
Message-ID: <120094.r641663234@nixpkgs.nixlore.dev>
In-Reply-To: <120094@nixpkgs.nixlore.dev>
References: <120094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120094#pullrequestreview-641663234
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

reviewing cinnamon through a nixOS VM


~~96bf6939b3f works~~

~~96bf6939b3f..77694c34c62 stops working, fallback mode enables - some segfault in cinnamon-wrapped~~

~~seems like a problem in master tho, so shouldn't delay this pr~~

update: seems like something else caused the segfault, after re-testing it seems to have vanished

Reviewed-by: mkg20001 <mkg20001@users.noreply.github.com>

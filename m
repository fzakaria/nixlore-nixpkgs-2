From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.brotlicffi: fix for python < 3.6 the same way the upstream does
Date: Sat, 13 Aug 2022 16:15:18 +0000
Message-ID: <143758.c1214183845@nixpkgs.nixlore.dev>
In-Reply-To: <143758@nixpkgs.nixlore.dev>
References: <143758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143758#issuecomment-1214183845
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am afraid enum34 is still used by too many packages.

I'll close this PR however, as Natron, my primary motivation, expects to release a Python3 supporting version soon.

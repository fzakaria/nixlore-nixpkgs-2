From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alice-vision: init at 3.0.0, add 3.1.0
Date: Wed, 04 Oct 2023 11:25:35 +0000
Message-ID: <256115.c1746678657@nixpkgs.nixlore.dev>
In-Reply-To: <256115@nixpkgs.nixlore.dev>
References: <256115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256115#issuecomment-1746678657
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Investigating the failing tests it turned out they happened due to a binary incompatibility with `cctag`. They are now fixed by disabling libEigen alignments when `cctag` support is enabled. In order to always use alignment, https://github.com/NixOS/nixpkgs/issues/258950 would have to be fixed.

At this point, from what I perceive this package is on-par with the monolithic build (https://github.com/NixOS/nixpkgs/commit/8411621db90bbf58420b0bb211882d0782d7d4d8).

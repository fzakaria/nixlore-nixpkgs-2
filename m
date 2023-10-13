From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 8.3.0 -> 8.4.0
Date: Fri, 13 Oct 2023 10:03:47 +0000
Message-ID: <260378.c1761254542@nixpkgs.nixlore.dev>
In-Reply-To: <260378@nixpkgs.nixlore.dev>
References: <260378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260378#issuecomment-1761254542
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might temporarily revert https://github.com/curl/curl/commit/6ab7e1990bd548059f08c471d20537bca13c67b6 or something.  The issue is in cyclic dependency on CoreServices from stdenv bootstrapping.

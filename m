From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] openstack-metadata-fetcher: do not fail if no user-data is provided
Date: Thu, 24 Feb 2022 17:13:33 +0000
Message-ID: <161634.c1050074548@nixpkgs.nixlore.dev>
In-Reply-To: <161634@nixpkgs.nixlore.dev>
References: <161634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161634#issuecomment-1050074548
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are unfortunately also failing without this patch. Since they passed on master, i consider there is no regression.

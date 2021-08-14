From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/formats: fix #133802
Date: Sat, 14 Aug 2021 14:57:17 +0000
Message-ID: <133807.r730100242@nixpkgs.nixlore.dev>
In-Reply-To: <133807@nixpkgs.nixlore.dev>
References: <133807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133807#pullrequestreview-730100242
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code-wise, LGTM.

I will wait someone with more experience to try to evaluate the impact of this change though. As far I remember, some Home-Manager modules relay on this generator so we may possibly break something (at least some tests).

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>

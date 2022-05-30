From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rich: 12.4.1 -> 12.4.4
Date: Mon, 30 May 2022 07:11:15 +0000
Message-ID: <175437.r988879581@nixpkgs.nixlore.dev>
In-Reply-To: <175437@nixpkgs.nixlore.dev>
References: <175437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175437#pullrequestreview-988879581
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The point of staging is to avoid rebuild churn, which is why rich was merged into staging. Eventually the related change will end up in master after #175150 gets merged in 5-10 days

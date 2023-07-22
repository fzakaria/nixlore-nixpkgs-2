From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: 0.6.14 -> 0.7.0
Date: Sat, 22 Jul 2023 01:40:54 +0000
Message-ID: <244746.r1541996703@nixpkgs.nixlore.dev>
In-Reply-To: <244746@nixpkgs.nixlore.dev>
References: <244746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244746#pullrequestreview-1541996703
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good job, lgtm!

I know you've only updated the package and swapped out the changelog. But is there any reason this package uses fetchurl and builds with unzip, rather than just using fetchzip?

Is it for the update script to work?

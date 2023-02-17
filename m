From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alembic: Fix install destinations
Date: Fri, 17 Feb 2023 18:21:51 +0000
Message-ID: <215528.c1435065687@nixpkgs.nixlore.dev>
In-Reply-To: <215528@nixpkgs.nixlore.dev>
References: <215528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215528#issuecomment-1435065687
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak Thanks, I think those failures are fallout due to #212787 (more precisely, commit f386825fa23a7b1e67e0c93e82bcbd318da03c86).
See the following Hydra failures:
- embree: https://hydra.nixos.org/build/208695406
- openimagedenoise: https://hydra.nixos.org/build/208739835

I was going to create an issue, but it turns out issues already exist for those failures: #216580, #216390

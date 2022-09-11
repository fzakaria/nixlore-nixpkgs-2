From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Sun, 11 Sep 2022 09:52:10 +0000
Message-ID: <172009.c1242928947@nixpkgs.nixlore.dev>
In-Reply-To: <172009@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#issuecomment-1242928947
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




> I tested my PR #180620 on both linux and mac 2 months ago and all builded. I didn't retested recently but it should still be in good shape. If you @kfiz mind reviewing. It is a full PR done.

I tested the v5 patch on darwin and that worked. I'll have a look at the other adjustments later, but would give @bryanasdev000  the lead here as he has the best overview.

If we think we are good to go, we can consider updating the v5 build to 5.0.12 which is the latest patch release. I have a version of that here https://github.com/kfiz/nixpkgs/commit/b48aa952ab788e14e5af5e44055d19fc9716d185

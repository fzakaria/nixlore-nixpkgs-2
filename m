From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.django-*: fix erroneous rev
Date: Sat, 14 Jan 2023 04:57:52 +0000
Message-ID: <210532.c1382662000@nixpkgs.nixlore.dev>
In-Reply-To: <210532@nixpkgs.nixlore.dev>
References: <210532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210532#issuecomment-1382662000
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To not introduce merge conflicts to staging-next, maybe we can cherry-pick e173a0544e14c38df6875267531ddaabd9bf702e 82779d710896f9ad0d68ad654a61a9e1eeadcd1f 697b730fc56ea48bb1275890486a6257891660ee, the `refs/tags/` will probably be re-added by update script (https://github.com/NixOS/nixpkgs/commit/7f5915b04801f383a3504a011601e2fb09dfedf8) :upside_down_face:

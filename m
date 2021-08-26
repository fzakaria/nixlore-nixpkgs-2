From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird cannot install any extension
Date: Thu, 26 Aug 2021 18:14:52 +0000
Message-ID: <134433.c906633475@nixpkgs.nixlore.dev>
In-Reply-To: <134433@nixpkgs.nixlore.dev>
References: <134433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134433#issuecomment-906633475
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the thread above, looks like:

- Thunderbird downloaded from https://www.thunderbird.net/en-US/thunderbird/all/ works fine.
- Rebuilding with "`export MOZ_REQUIRE_SIGNING=`" fixes add-ons and language packs verification issue.

From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/04 better control test env symbols
Date: Fri, 20 Aug 2021 16:51:50 +0000
Message-ID: <125992.c902825139@nixpkgs.nixlore.dev>
In-Reply-To: <125992@nixpkgs.nixlore.dev>
References: <125992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125992#issuecomment-902825139
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat either @blaggacao or i will fix this asap. 

it is too easy to miss a few tests. we should basically run all tests automatically on such a piece of code like the integration test driver. ideally, we should have some kind of blocking ci that doesn't allow to merge such stuff at all if not all tests stay regression, free. simply running all tests is also not great because some tests have been broken and maintainerless for a long time. any advice?

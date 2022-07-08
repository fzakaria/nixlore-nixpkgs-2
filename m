From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] go_1_18: Use apple_sdk_11_0.callPackage
Date: Fri, 08 Jul 2022 12:09:51 +0000
Message-ID: <180704.r1032822203@nixpkgs.nixlore.dev>
In-Reply-To: <180704@nixpkgs.nixlore.dev>
References: <180704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180704#pullrequestreview-1032822203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the easiest is that I cherry-pick the darwin fix commit into my branch when it is done because I need to rebase that on master again to remove new occurrences of buildGo118Module

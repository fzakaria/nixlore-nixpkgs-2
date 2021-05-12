From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikitlearn: disable flaky test
Date: Wed, 12 May 2021 22:49:56 +0000
Message-ID: <122687.c840143262@nixpkgs.nixlore.dev>
In-Reply-To: <122687@nixpkgs.nixlore.dev>
References: <122687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122687#issuecomment-840143262
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for checking @risicle. 

I'm wondering if I should disable all tests with this wildcard: `NuSVC()*memmap=True`

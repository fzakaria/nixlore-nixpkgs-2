From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zephyr-sdk: init at 0.16.1
Date: Wed, 13 Sep 2023 20:51:03 +0000
Message-ID: <255017.c1718300432@nixpkgs.nixlore.dev>
In-Reply-To: <255017@nixpkgs.nixlore.dev>
References: <255017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255017#issuecomment-1718300432
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How are you testing this?

Just building it - it's just a collection of files for the SDK to work. But as the PR says, testing will have to be done with someone access to a Zephyr compatible board - I'm not around my workstation right now and won't be for the foreseeable future, so I can't do the actual testing (although I doubt it doesn't work since this should be identical to what Zephyr ships :))

If you look at the previous PR https://github.com/NixOS/nixpkgs/pull/141694 you can see how they tested it - ideally we'd do that here too.

From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [23.05] nixVersions: 2.15.0 -> 2.15.1, nixVersions: add 2.16.1, nixVersions.minver: init
Date: Wed, 07 Jun 2023 11:54:12 +0000
Message-ID: <236430.c1580649114@nixpkgs.nixlore.dev>
In-Reply-To: <236430@nixpkgs.nixlore.dev>
References: <236430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236430#issuecomment-1580649114
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I missed that this would change `nixVersions.stable`. I removed #233439.

> Why does this comply for backport criteria?

It complies with the criteria "Version updates which include new functionality (but no breaking changes)". I for example would like to use Nix 2.16 (because it features trustless remote builds) with NixOS 23.05 without pulling in unstable.

@RaitoBezarius I'd be happy to get more feedback on this new version. It's my first backporting PR...

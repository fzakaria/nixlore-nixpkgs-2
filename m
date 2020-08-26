From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: Store the customisation layer as a tarball
Date: Wed, 26 Aug 2020 21:28:53 +0000
Message-ID: <95409.r475872612@nixpkgs.nixlore.dev>
In-Reply-To: <95409@nixpkgs.nixlore.dev>
References: <95409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95409#pullrequestreview-475872612
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the no-store-paths test case, the most useful property still holds. The others are micro-optimizations. It seems like the test case now has a useless assertions about `custom-true` though.
Otherwise looks good afaict.

From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: fix musl build
Date: Sun, 17 Oct 2021 01:33:10 +0000
Message-ID: <141922.c945032998@nixpkgs.nixlore.dev>
In-Reply-To: <141922@nixpkgs.nixlore.dev>
References: <141922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141922#issuecomment-945032998
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the number of rebuilds on this PR is an issue, I have no problem with sending it to staging.

If a patch works on all platforms, best practice is to apply it unconditionally. We have quite a few musl-conditional patches in nixpkgs which simply don't apply and fail the build, because they weren't tested on musl when upgrading.

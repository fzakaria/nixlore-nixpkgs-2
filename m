From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial: 6.1.4 -> 6.2
Date: Tue, 12 Jul 2022 12:36:55 +0000
Message-ID: <181183.r1035730420@nixpkgs.nixlore.dev>
In-Reply-To: <181183@nixpkgs.nixlore.dev>
References: <181183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181183#pullrequestreview-1035730420
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Some tests appear to be failing due to unexpected Python 3.12 deprecation
warnings and other outputs which changed. They do not impact the ability of the
program to work, so I think we can merge this update without issue.

Reviewed-by: pacien <pacien@users.noreply.github.com>

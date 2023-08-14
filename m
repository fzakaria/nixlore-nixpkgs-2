From: "jbgosselin" <jbgosselin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.aenum: 3.1.12 -> 3.1.15
Date: Mon, 14 Aug 2023 15:37:34 +0000
Message-ID: <241853.r1577120532@nixpkgs.nixlore.dev>
In-Reply-To: <241853@nixpkgs.nixlore.dev>
References: <241853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241853#pullrequestreview-1577120532
X-GitHub-Login: jbgosselin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I actually think there is a regression introduced with aenum and that's why the tests are not passing anymore. 

I think since a certain version, aenum seems to require `*.value` to be called in order to retrieve the underlying value instead of the type name.

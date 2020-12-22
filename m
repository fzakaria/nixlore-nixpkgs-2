From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 5.8.1 -> 5.9.0
Date: Tue, 22 Dec 2020 21:20:10 +0000
Message-ID: <107409.r557373135@nixpkgs.nixlore.dev>
In-Reply-To: <107409@nixpkgs.nixlore.dev>
References: <107409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107409#pullrequestreview-557373135
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> The package builds fine, but I can't actually run it:

As commented in the above-linked PR, this happens when `ulauncher` is launched in an ephemeral shell rather than being installed. Since this version bump has the same bug (rather than being a regression), I'm in favor of merging this version bump then figuring out the bug (or at least providing a better error message) in a separate PR

Reviewed-by: aaronjanse <aaronjanse@users.noreply.github.com>

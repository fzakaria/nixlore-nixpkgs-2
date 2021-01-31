From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vendor-reset: init at unstable-2021-02-16
Date: Sun, 31 Jan 2021 06:10:45 +0000
Message-ID: <103816.c770333501@nixpkgs.nixlore.dev>
In-Reply-To: <103816@nixpkgs.nixlore.dev>
References: <103816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103816#issuecomment-770333501
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated PR to vendor-reset version 0.1.0.

> Than restrict the version to exclude the build failures above.

I don't think the failures are related to the vendor-reset itself, as it builds fine for some of the "failing" kernel versions locally, but in 19.09 channel.

Unfortunately, I can't do nixpkgs-review myself, as it pulls **a lot** of dependencies.

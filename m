From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] transmission: use freeformType on settings and various fixes
Date: Thu, 03 Sep 2020 15:52:02 +0000
Message-ID: <96655.r481942316@nixpkgs.nixlore.dev>
In-Reply-To: <96655@nixpkgs.nixlore.dev>
References: <96655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96655#pullrequestreview-481942316
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In addition to the things below, the descriptions of options `downloadDirPermissions` and `home` can be updated to reference the new options.

Also as another improvement to this module: There's `homeDir` defined in a `let in` at the top which can be removed (its usages need to be fixed though).

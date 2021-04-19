From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix build of `parameterized` package
Date: Mon, 19 Apr 2021 19:04:07 +0000
Message-ID: <119888.c822706447@nixpkgs.nixlore.dev>
In-Reply-To: <119888@nixpkgs.nixlore.dev>
References: <119888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119888#issuecomment-822706447
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that fixes the build indeed!

Could you open an issue upstream and link it in a comment in `configuration-common.nix`, so it's easier to track we can remove the override, as well? Also it'd be nice if you could edit the commit message to be in [line with the others](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes).

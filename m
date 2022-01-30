From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: 5.4.2 -> 5.5.2
Date: Sun, 30 Jan 2022 00:06:22 +0000
Message-ID: <156291.r867019404@nixpkgs.nixlore.dev>
In-Reply-To: <156291@nixpkgs.nixlore.dev>
References: <156291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156291#pullrequestreview-867019404
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for the PR and stepping up to maintain as well @dduan and thank you @dtzWill for the review. I agree that `fetchAppleRepo` is a good addition to `fetchSwiftRelease` for dependencies that do not conform to the standard swift release tag. The only thing I think that needs to be changed is consolidating the dependency version variables at the top again, like @dtzWill said, and leaving that comment so that it is easier to look up those versions for a given release.

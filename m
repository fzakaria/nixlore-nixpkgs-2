From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/types.nix: listOf.check needs to check the elements
Date: Fri, 03 Jun 2022 16:13:57 +0000
Message-ID: <173568.r995162486@nixpkgs.nixlore.dev>
In-Reply-To: <173568@nixpkgs.nixlore.dev>
References: <173568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568#pullrequestreview-995162486
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Strong :-1:, this PR is not acceptable like this. As already explained in https://github.com/NixOS/nixpkgs/pull/173568#issuecomment-1131515152, the module system does check `listOf`'s fully, and that's the way in which `listOf` is intended to be used. So if you want meta to be fully checked you should make it use `mergeDefinitions`.

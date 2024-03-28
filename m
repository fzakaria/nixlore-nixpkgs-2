From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hikari: init at 2.0.0.dev124
Date: Thu, 28 Mar 2024 08:48:10 +0000
Message-ID: <232557.c2024689207@nixpkgs.nixlore.dev>
In-Reply-To: <232557@nixpkgs.nixlore.dev>
References: <232557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232557#issuecomment-2024689207
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new revision of the PR removes the complex update logic in favor of the `fastly` method [mentioned here](https://github.com/NixOS/nixpkgs/pull/232557#discussion_r1271327627). As a result, this package is slightly simpler to maintain.

Since it's been a while, this PR was also updated to use v2.0.0.dev122, as well as being rebased onto the lastest `master` (in case something changed in these 6 months).

Sorry for the long wait!

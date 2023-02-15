From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Wed, 15 Feb 2023 15:30:46 +0000
Message-ID: <175000.r1299730842@nixpkgs.nixlore.dev>
In-Reply-To: <175000@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#pullrequestreview-1299730842
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good overall! However, I thought it would be nice to get rid of `PermissionsStartOnly` and have `DynamicUser` and `StateDirectory` setup working, so I've opened https://github.com/shyim/nixpkgs/pull/1. It also includes some other minor fixes to the documentation and the start script.

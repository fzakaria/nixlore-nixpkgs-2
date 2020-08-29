From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PULL_REQUEST_TEMPLATE: Encourage maintainers to test cross-building
Date: Sat, 29 Aug 2020 10:07:36 +0000
Message-ID: <96568.c683268653@nixpkgs.nixlore.dev>
In-Reply-To: <96568@nixpkgs.nixlore.dev>
References: <96568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96568#issuecomment-683268653
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cross-platform is too wide, there are too many different archs to compile to. We also do not have any cross CI (I don't count the cross Hydra set for master, its not used for gating).

The issue I encounter the most when dealing with cross-build issues is that dependencies are not correctly defined, eg. using buildInputs instead of nativeBuildInputs or using perl instead of buildPerl. These issues should show when building against basically any foreign platform. We don't need to have an air-tight solution here to remove a lot of issues from the current state of things.

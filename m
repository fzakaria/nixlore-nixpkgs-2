From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: make `either` expose submodules
Date: Wed, 04 Jan 2023 11:04:55 +0000
Message-ID: <208227.c1370783954@nixpkgs.nixlore.dev>
In-Reply-To: <208227@nixpkgs.nixlore.dev>
References: <208227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208227#issuecomment-1370783954
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe add the new behavior behind a feature flag?

Seems reasonable. So like, add a boolean `lib.eitherSubmodules` that controls the feature, and users can do `lib = lib.extend (_: _: { eitherSubmodules = true; });`? (What's the performance impact of this?)

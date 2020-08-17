From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] buildGo{Module,Package} packages: remove enableParallelBuilding = true
Date: Mon, 17 Aug 2020 06:42:34 +0000
Message-ID: <95639.c674692655@nixpkgs.nixlore.dev>
In-Reply-To: <95639@nixpkgs.nixlore.dev>
References: <95639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95639#issuecomment-674692655
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we even need a `enableParallelBuilding` option for `buildGo{Module,Package}`?

It does not have an effect, but maybe it should: https://github.com/NixOS/nixpkgs/issues/95595 Right now I don't see a use-case for it though. The ecosystem is mostly fine with parallel builds.

From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marp-cli: init at 3.1.0
Date: Wed, 26 Jul 2023 10:29:25 +0000
Message-ID: <244504.c1651508760@nixpkgs.nixlore.dev>
In-Reply-To: <244504@nixpkgs.nixlore.dev>
References: <244504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244504#issuecomment-1651508760
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ofborg-eval fails but I thought it had been solved in #214952 😕

This is a different issue, unfortunately. You still need to manually fetch deps with `offlineCache = fetchYarnDeps { ... }` and also vendor `package.json` with yarn2nix, but I was cooking up a patch to allow it to work without vendoring `package.json` or IFD and updating the documentation to describe such

But for now, I guess you'll just have to vendor it

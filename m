From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.postcss-cli: add passthru.tests
Date: Wed, 14 Jul 2021 16:55:19 +0000
Message-ID: <130204.c880054426@nixpkgs.nixlore.dev>
In-Reply-To: <130204@nixpkgs.nixlore.dev>
References: <130204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130204#issuecomment-880054426
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This could be run as installCheckPhase instead.

`installCheckPhase` doesn't have a clean environment. The lack of `node_modules` or related environment variables in the extra derivation is an important feature.

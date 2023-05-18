From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] npmHooks.npmConfigHook: add npmRoot option
Date: Thu, 18 May 2023 02:19:52 +0000
Message-ID: <230991.c1552315686@nixpkgs.nixlore.dev>
In-Reply-To: <230991@nixpkgs.nixlore.dev>
References: <230991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230991#issuecomment-1552315686
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just needs documentation, but implementation should be good.

Some notes:
1. Do we want `src = "${src}/foo"` or `sourceRoot` to be the only way to integrate `fetchNpmDeps` into this (which either only supports directory sources, or has bad UX.), or should we add support for something else?
2. @ajs124 Any clue why (presumably?) the same Webpack and Node version combination suddenly require the legacy OpenSSL flag for botamusique?

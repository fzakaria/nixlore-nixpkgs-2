From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] npmHooks.npmConfigHook: add npmRoot option
Date: Fri, 19 May 2023 09:25:14 +0000
Message-ID: <230991.c1554292299@nixpkgs.nixlore.dev>
In-Reply-To: <230991@nixpkgs.nixlore.dev>
References: <230991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230991#issuecomment-1554292299
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ajs124 Any clue why (presumably?) the same Webpack and Node version combination suddenly require the legacy OpenSSL flag for botamusique?

It's not the same version. Pre #230092, there's a `nodejs = pkgs.nodejs_14;` in there. That was my motivation for #230092, moving from a soon to me marked EOL nodejs release to a supported one.

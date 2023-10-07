From: "orangecms" <orangecms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Occasionally, buildNpmPackage fails to download node_modules
Date: Sat, 07 Oct 2023 02:10:34 +0000
Message-ID: <257805.c1751561986@nixpkgs.nixlore.dev>
In-Reply-To: <257805@nixpkgs.nixlore.dev>
References: <257805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257805#issuecomment-1751561986
X-GitHub-Login: orangecms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I added some more debug prints and searched for the error, I found people suggesting that it might be rate limiting - could be too many parallel or duplicate requests. WDYT?

Re npm: I do not face this issue in a regular `npm install` for an app that would error with Nix via `fetch-npm-deps`.

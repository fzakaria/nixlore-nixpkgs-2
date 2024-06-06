From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add nixpkgs tooling for `pnpm-lock.yaml`
Date: Thu, 06 Jun 2024 20:07:49 +0000
Message-ID: <231513.c2153323427@nixpkgs.nixlore.dev>
In-Reply-To: <231513@nixpkgs.nixlore.dev>
References: <231513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231513#issuecomment-2153323427
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An install hook like buildNpmPackage has should be pretty easy to do in theory using [`pnpm deploy`](https://pnpm.io/cli/deploy), but it seems to have some issues right now (see https://github.com/pnpm/pnpm/issues/5315)

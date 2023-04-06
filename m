From: "chaoky" <chaoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.pnpm: 7.29.1 -> 8.1.1
Date: Thu, 06 Apr 2023 15:07:27 +0000
Message-ID: <224851.c1499225242@nixpkgs.nixlore.dev>
In-Reply-To: <224851@nixpkgs.nixlore.dev>
References: <224851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224851#issuecomment-1499225242
X-GitHub-Login: chaoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to get [automatic updates](https://github.com/ryantm/nixpkgs-update), we could maybe pull pnpm out of `nodeModules` and use `buildNpmPackage` instead

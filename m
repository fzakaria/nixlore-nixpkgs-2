From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: symlink manpages to the correct output directory
Date: Fri, 18 Aug 2023 11:12:49 +0000
Message-ID: <249932.r1584374834@nixpkgs.nixlore.dev>
In-Reply-To: <249932@nixpkgs.nixlore.dev>
References: <249932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249932#pullrequestreview-1584374834
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This shouldn't use the man directory by default. Instead we have to respect the `"man"` key in `package.json`: https://github.com/mapbox/carto/blob/v1.2.0/package.json#L30
Also see https://docs.npmjs.com/cli/v6/configuring-npm/package-json/#man

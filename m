From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs*: normalise names to better fit other packages
Date: Mon, 28 Nov 2022 03:20:29 +0000
Message-ID: <199835.r1195150400@nixpkgs.nixlore.dev>
In-Reply-To: <199835@nixpkgs.nixlore.dev>
References: <199835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199835#pullrequestreview-1195150400
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. Please fix eval.
2. This seems to add a `node-composition.nix` file to `open-stage-control`, when it is not needed (the package uses `buildNpmPackage`).

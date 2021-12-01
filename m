From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildOcamlJane: use fetchFromGitHub
Date: Wed, 01 Dec 2021 17:43:35 +0000
Message-ID: <148171.r820613685@nixpkgs.nixlore.dev>
In-Reply-To: <148171@nixpkgs.nixlore.dev>
References: <148171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148171#pullrequestreview-820613685
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Breaks all reverse dependencies in its current state (since `fetchurl`->`fetchzip`).

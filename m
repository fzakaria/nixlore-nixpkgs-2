From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildOcamlJane: use fetchFromGitHub
Date: Wed, 01 Dec 2021 17:49:54 +0000
Message-ID: <148171.c983890343@nixpkgs.nixlore.dev>
In-Reply-To: <148171@nixpkgs.nixlore.dev>
References: <148171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148171#issuecomment-983890343
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every package that uses `buildOCamlJane` would fail with hash mismatches (obscured by the binary cache for now), because `fetchzip` and `fetchurl` produce different hashes.

This change would be fine *if* you went around and updated all hashes.

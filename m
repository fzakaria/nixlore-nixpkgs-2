From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: support debug builds
Date: Wed, 03 Mar 2021 18:50:25 +0000
Message-ID: <115008.r603234846@nixpkgs.nixlore.dev>
In-Reply-To: <115008@nixpkgs.nixlore.dev>
References: <115008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115008#pullrequestreview-603234846
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good catch. But, since the hooks can be used outside `buildRustPackage`, we should not have such logic in the definition of `buildRustPackage` (see the comment below).

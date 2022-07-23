From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages: add update script
Date: Sat, 23 Jul 2022 19:43:29 +0000
Message-ID: <182128.c1193178787@nixpkgs.nixlore.dev>
In-Reply-To: <182128@nixpkgs.nixlore.dev>
References: <182128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182128#issuecomment-1193178787
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My main issue with this is that all of the formatting changes make it very hard to see the main change to the derivation (adding `passthru.updateScript`). Do you mind reverting them?

Heres a link: https://github.com/NixOS/nixpkgs/pull/182128/files#diff-65a4812ca2ad9f1d86d284c2cbed81a19ff0c894de0eab51a7d5ba1654322328R207

That + inheriting `version` in `passthru` are the only actual changes in the derivation, as shown by ofborg reporting no rebuilds since only `passthru` attributes are changed.

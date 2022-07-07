From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: Force package names to include the version number
Date: Thu, 07 Jul 2022 04:15:33 +0000
Message-ID: <180421.c1177044504@nixpkgs.nixlore.dev>
In-Reply-To: <180421@nixpkgs.nixlore.dev>
References: <180421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180421#issuecomment-1177044504
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We typically only carry a single version of libraries so once updated from 1.10.17 to 1.10.18, your only way to get the older version is to override the derivation and set the src to point to the previous version.

Alternatively, you can pin nixpkgs to a commit from before the upgrade.

nixpkgs isn't a collection of multiple versions of multiple libraries you can mix and match - it's more like a point in time snapshot (similar to xBSD).

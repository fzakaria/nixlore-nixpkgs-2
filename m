From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: data: convert to stdenvNoCC.mkDerivation
Date: Wed, 01 Feb 2023 01:47:56 +0000
Message-ID: <213765.c1411328704@nixpkgs.nixlore.dev>
In-Reply-To: <213765@nixpkgs.nixlore.dev>
References: <213765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213765#issuecomment-1411328704
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The one downside of this approach is that the entire CLDR ends up unpacked to store as an intermediate step. `cldr-annotations` is about 91MB, while the entirety of the CLDR is 242MB unpacked, and we don't use the rest of it elsewhere.

Would you prefer that I convert it to `fetchurl` for storage constraints?

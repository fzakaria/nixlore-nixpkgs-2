From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winbox: 3.37 -> 3.38
Date: Fri, 12 May 2023 17:17:24 +0000
Message-ID: <230490.r1424891320@nixpkgs.nixlore.dev>
In-Reply-To: <230490@nixpkgs.nixlore.dev>
References: <230490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230490#pullrequestreview-1424891320
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should use stdenvNoCC.mkDerivation to build a real package instead of symlink joining multiple things

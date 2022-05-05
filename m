From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.mkDerivation Support creating overlay style overridable recursive attribute sets
Date: Thu, 05 May 2022 08:57:25 +0000
Message-ID: <171535.r963056200@nixpkgs.nixlore.dev>
In-Reply-To: <171535@nixpkgs.nixlore.dev>
References: <171535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171535#pullrequestreview-963056200
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think we should do this, because it's over-engineered and the whole function shouldn't exist. Why not just add the dependency in the actual packages?

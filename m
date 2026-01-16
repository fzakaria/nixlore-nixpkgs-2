From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis, qgis-ltr: fix dependencies on darwin
Date: Fri, 16 Jan 2026 01:45:38 +0000
Message-ID: <157862.c3757712275@nixpkgs.nixlore.dev>
In-Reply-To: <157862@nixpkgs.nixlore.dev>
References: <157862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157862#issuecomment-3757712275
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lovely. Working on it but might take a few rounds -- the darwin packaging changes here need some tweaks for Qt6 (which is to be expected). If anyone can confirm that 3.x is working okay here we could still merge this independent of what ends up upstream -- which can then hopefully easily be adapted as we migrate to 4 here in the near future.

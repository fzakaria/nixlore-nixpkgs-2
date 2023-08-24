From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parrot: init at 1.6.0
Date: Thu, 24 Aug 2023 23:43:35 +0000
Message-ID: <250640.r1594606185@nixpkgs.nixlore.dev>
In-Reply-To: <250640@nixpkgs.nixlore.dev>
References: <250640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250640#pullrequestreview-1594606185
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd suggest using [`meta = with lib;`](https://nixos.org/manual/nixpkgs/stable/#chap-meta) as the manual uses; also, missing `meta.platforms`

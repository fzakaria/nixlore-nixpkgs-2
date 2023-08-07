From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] evsieve: init at 1.3.1
Date: Mon, 07 Aug 2023 20:07:04 +0000
Message-ID: <206339.r1566075563@nixpkgs.nixlore.dev>
In-Reply-To: <206339@nixpkgs.nixlore.dev>
References: <206339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206339#pullrequestreview-1566075563
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looking good! 

Please avoid using `pkgs` in nixpkgs derivations. It's nice while testing, but it hampers overridability.

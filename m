From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] efont-unicode: init at 0.4.2
Date: Fri, 11 Jun 2021 19:42:11 +0000
Message-ID: <126593.c859800614@nixpkgs.nixlore.dev>
In-Reply-To: <126593@nixpkgs.nixlore.dev>
References: <126593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126593#issuecomment-859800614
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, well, it looks a bit arbitrary (and confusing) to pull in xorg to me. I'd prefer the explicit passing of the xorg attribute (even if it requires the `buildPackages`), but it's ok.

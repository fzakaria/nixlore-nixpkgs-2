From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: init at 0.15.1
Date: Wed, 20 Apr 2022 19:55:42 +0000
Message-ID: <169470.r947690487@nixpkgs.nixlore.dev>
In-Reply-To: <169470@nixpkgs.nixlore.dev>
References: <169470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169470#pullrequestreview-947690487
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

fails on darwin-aarch (and likely all others that aren't linux-amd64), the GOOS/GOARCH won't be changed from their defaults in makefile.

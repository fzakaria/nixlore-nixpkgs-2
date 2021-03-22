From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaycwd: init at 0.0.1
Date: Mon, 22 Mar 2021 19:59:26 +0000
Message-ID: <117176.r617928773@nixpkgs.nixlore.dev>
In-Reply-To: <117176@nixpkgs.nixlore.dev>
References: <117176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117176#pullrequestreview-617928773
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The bot already mentioned this. Hooks should be called in all defined phases here (e.g. `configurePhase`, `buildPhase`, `installPhase`)

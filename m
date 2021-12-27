From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.homeassistant: build homeassistant package (proposal)
Date: Mon, 27 Dec 2021 17:48:41 +0000
Message-ID: <152331.c1001675249@nixpkgs.nixlore.dev>
In-Reply-To: <152331@nixpkgs.nixlore.dev>
References: <152331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152331#issuecomment-1001675249
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's right, but if you want to run the tests and use things like https://github.com/MatthewFlamm/pytest-homeassistant-custom-component you need to have it as an importable package outside of the HA installation.

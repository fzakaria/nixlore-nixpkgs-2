From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.sgp4: remove tox
Date: Thu, 24 Nov 2022 10:40:31 +0000
Message-ID: <201398.c1326268224@nixpkgs.nixlore.dev>
In-Reply-To: <201398@nixpkgs.nixlore.dev>
References: <201398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201398#issuecomment-1326268224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should write into the checkPhase what tox is doing especially when it executes pytest and instead use pytestCheckHook but thats fine for now.

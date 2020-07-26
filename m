From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: recommonmark doesn't build because of failing tests with sphinx 3
Date: Sun, 26 Jul 2020 10:07:01 +0000
Message-ID: <93117.c663968644@nixpkgs.nixlore.dev>
In-Reply-To: <93117@nixpkgs.nixlore.dev>
References: <93117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93117#issuecomment-663968644
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested reverting sphinx back to 2.3.1 (I reverted to 84cf00f98031e93f389f1eb93c4a7374a33cc0a9) and it works again. Maybe we need a sphinx2 package?

Edit: fixed the commit hash

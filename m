From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.32.1 -> 1.34.0
Date: Fri, 05 May 2023 19:41:26 +0000
Message-ID: <230111.c1536696808@nixpkgs.nixlore.dev>
In-Reply-To: <230111@nixpkgs.nixlore.dev>
References: <230111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230111#issuecomment-1536696808
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

plawyright updates should update playwright-driver as well since the path to browser contains the version number. Not sure how to enforce that (assert/tests). If playwright-driver is updated,  playwright-test must be as well. Probaly need an updater script ?
